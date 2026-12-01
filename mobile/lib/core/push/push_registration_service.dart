import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../l10n/app_localizations.dart';
import '../auth/device_token_store.dart';
import '../network/api_client.dart';
import '../network/api_endpoints.dart';
import '../network/http_method.dart';
import 'push_native_bridge.dart';
import 'push_registration_store.dart';

class PushRegistrationService {
  PushRegistrationService({
    required this._apiClient,
    required this._deviceTokenStore,
    required this._nativeBridge,
    required this._registrationStore,
    required this._localeCodeProvider,
  });

  final ApiClient _apiClient;
  final DeviceTokenStore _deviceTokenStore;
  final PushNativeBridge _nativeBridge;
  final PushRegistrationStore _registrationStore;
  final String Function() _localeCodeProvider;
  String? _verifiedTokenInSession;
  String? _verifiedLocaleInSession;
  String? _verifiedAccountLocaleInSession;

  /// Tells the server the app language, which it uses for emailed reports.
  /// Separate from the token, because accounts without push still get email.
  Future<void> syncAccountLocale() async {
    final localeCode = _normalizeLocaleCode(_localeCodeProvider());
    if (_verifiedAccountLocaleInSession == localeCode) {
      return;
    }
    await _apiClient.request(
      path: ApiEndpoints.legacyAction('set_account_locale'),
      method: HttpMethod.post,
      body: <String, dynamic>{'locale': localeCode},
    );
    _verifiedAccountLocaleInSession = localeCode;
  }

  /// [force] skips the once-per-app-run shortcut. Use it after the server
  /// signed every device out of push (for example after a password change),
  /// so this device registers its token again right away.
  Future<bool> syncRegistration({bool force = false}) async {
    if (!_supportsPushRegistration) {
      return false;
    }

    final pushToken = await _nativeBridge.requestPushToken();
    if (pushToken == null || pushToken.isEmpty) {
      return false;
    }

    final localeCode = _normalizeLocaleCode(_localeCodeProvider());
    final previousToken = await _registrationStore.readRegisteredToken();
    // Always verify current token with backend at least once per app session.
    // This recovers from server-side token deactivation (for example after
    // migrations, manual cleanup, or stale-token invalidation) while still
    // avoiding repeated register calls in the same app run.
    if (!force &&
        previousToken == pushToken &&
        _verifiedTokenInSession == pushToken &&
        _verifiedLocaleInSession == localeCode) {
      return true;
    }

    final deviceUid = await _deviceTokenStore.getOrCreateToken();
    final appBundle = await _loadBundleId();

    await _apiClient.request(
      path: ApiEndpoints.legacyAction('register_push_token'),
      method: HttpMethod.post,
      body: <String, dynamic>{
        'push_token': pushToken,
        'platform': _platformLabel,
        'provider': _providerLabel,
        'device_uid': deviceUid,
        if (appBundle.isNotEmpty) 'app_bundle': appBundle,
        'locale': localeCode,
      },
    );

    await _registrationStore.writeRegisteredToken(pushToken);
    _verifiedTokenInSession = pushToken;
    _verifiedLocaleInSession = localeCode;
    return true;
  }

  /// This device's push token, if the app has one; sent with logout so the
  /// server can switch it off even when [unregisterCurrentDevice] fails.
  Future<String?> currentDeviceToken() async {
    if (!_supportsPushRegistration) return null;
    try {
      final token =
          await _nativeBridge.readCachedPushToken() ??
          await _registrationStore.readRegisteredToken();
      return token == null || token.isEmpty ? null : token;
    } catch (_) {
      return null;
    }
  }

  Future<void> unregisterCurrentDevice() async {
    _verifiedAccountLocaleInSession = null;
    if (!_supportsPushRegistration) {
      return;
    }

    final token =
        await _nativeBridge.readCachedPushToken() ??
        await _registrationStore.readRegisteredToken();
    if (token == null || token.isEmpty) {
      return;
    }

    try {
      await _apiClient.request(
        path: ApiEndpoints.legacyAction('unregister_push_token'),
        method: HttpMethod.post,
        body: <String, dynamic>{'push_token': token},
      );
    } finally {
      // Clear local marker even if request fails; next login will re-register.
      await _registrationStore.writeRegisteredToken(null);
      _verifiedTokenInSession = null;
      _verifiedLocaleInSession = null;
    }
  }

  bool get _supportsPushRegistration {
    if (kIsWeb) {
      return false;
    }
    return defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.android;
  }

  String get _platformLabel {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return 'ios';
    }
    return 'android';
  }

  String get _providerLabel {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return 'apns';
    }
    return 'fcm';
  }

  Future<String> _loadBundleId() async {
    try {
      final info = await PackageInfo.fromPlatform();
      return info.packageName.trim();
    } catch (_) {
      return '';
    }
  }

  String _normalizeLocaleCode(String raw) {
    final language = raw.trim().toLowerCase().split(RegExp('[-_]')).first;
    final normalized = language == 'no' ? 'nb' : language;
    return AppLocalizations.supportedLocales.any(
          (locale) => locale.languageCode == normalized,
        )
        ? normalized
        : 'en';
  }
}
