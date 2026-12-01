import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../network/api_client.dart';
import '../network/api_endpoints.dart';
import '../network/http_method.dart';

/// What the server said about this build (docs/api/app-update.md).
enum AppUpdateLevel { none, recommended, required }

@immutable
class AppUpdateState {
  const AppUpdateState({
    this.level = AppUpdateLevel.none,
    this.storeUrl = '',
    this.recommendedBuild = 0,
  });

  final AppUpdateLevel level;
  final String storeUrl;
  final int recommendedBuild;

  @override
  bool operator ==(Object other) =>
      other is AppUpdateState &&
      other.level == level &&
      other.storeUrl == storeUrl &&
      other.recommendedBuild == recommendedBuild;

  @override
  int get hashCode => Object.hash(level, storeUrl, recommendedBuild);
}

/// The platform name the server knows and this app's build number.
typedef AppBuildInfo = ({String platform, int build});

/// Device memory for the update check: a `required` answer, so the block also
/// holds offline after a restart, and when a recommendation was put off.
class AppUpdateStore {
  static const _requiredMinKey = 'app_update_required_min_build';
  static const _requiredUrlKey = 'app_update_required_store_url';
  static const _dismissedBuildKey = 'app_update_dismissed_build';
  static const _dismissedAtKey = 'app_update_dismissed_at_ms';

  Future<({int minBuild, String storeUrl})> readRequired() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return (
        minBuild: prefs.getInt(_requiredMinKey) ?? 0,
        storeUrl: prefs.getString(_requiredUrlKey) ?? '',
      );
    } catch (_) {
      return (minBuild: 0, storeUrl: '');
    }
  }

  Future<void> writeRequired(int minBuild, String storeUrl) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (minBuild <= 0) {
        await prefs.remove(_requiredMinKey);
        await prefs.remove(_requiredUrlKey);
      } else {
        await prefs.setInt(_requiredMinKey, minBuild);
        await prefs.setString(_requiredUrlKey, storeUrl);
      }
    } catch (_) {
      // Without storage the block simply needs the server again.
    }
  }

  Future<({int build, DateTime? at})> readDismissed() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final ms = prefs.getInt(_dismissedAtKey);
      return (
        build: prefs.getInt(_dismissedBuildKey) ?? 0,
        at: ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms),
      );
    } catch (_) {
      return (build: 0, at: null);
    }
  }

  Future<void> writeDismissed(int build, DateTime at) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_dismissedBuildKey, build);
      await prefs.setInt(_dismissedAtKey, at.millisecondsSinceEpoch);
    } catch (_) {
      // At worst the card shows again.
    }
  }
}

/// Asks the server whether this build must or should be updated. Never blocks
/// because of a network problem: offline, errors and unknown answers count as
/// "nothing to do", except a `required` already remembered on this device.
class AppUpdateChecker extends ChangeNotifier {
  AppUpdateChecker({
    required this._apiClient,
    AppUpdateStore? store,
    Future<AppBuildInfo?> Function()? buildInfo,
    DateTime Function()? now,
    this.interval = const Duration(hours: 1),
    this.laterFor = const Duration(days: 3),
  }) : _store = store ?? AppUpdateStore(),
       _buildInfo = buildInfo ?? _platformBuildInfo,
       _now = now ?? DateTime.now;

  final ApiClient _apiClient;
  final AppUpdateStore _store;
  final Future<AppBuildInfo?> Function() _buildInfo;
  final DateTime Function() _now;

  /// At most one server check per [interval] (start and returns to foreground).
  final Duration interval;

  /// How long "Later" hides a recommendation for the same build.
  final Duration laterFor;

  AppUpdateState _state = const AppUpdateState();
  AppBuildInfo? _info;
  DateTime? _lastCheck;
  Future<void>? _running;
  bool _recommendationHidden = false;

  AppUpdateState get state => _state;

  /// True when the bottom card should show.
  bool get showRecommendation =>
      _state.level == AppUpdateLevel.recommended && !_recommendationHidden;

  static Future<AppBuildInfo?> _platformBuildInfo() async {
    if (kIsWeb) return null;
    final platform = switch (defaultTargetPlatform) {
      TargetPlatform.iOS => 'ios',
      TargetPlatform.android => 'android',
      _ => null,
    };
    if (platform == null) return null;
    try {
      final info = await PackageInfo.fromPlatform();
      final build = int.tryParse(info.buildNumber.trim());
      return build == null || build <= 0
          ? null
          : (platform: platform, build: build);
    } catch (_) {
      return null;
    }
  }

  /// Applies a block remembered on this device, then asks the server.
  Future<void> start() async {
    _info ??= await _buildInfo();
    final info = _info;
    if (info == null) return;
    final remembered = await _store.readRequired();
    if (remembered.minBuild > info.build) {
      _set(
        AppUpdateState(
          level: AppUpdateLevel.required,
          storeUrl: remembered.storeUrl,
        ),
      );
    }
    await check(force: true);
  }

  /// Asks the server unless it was asked within [interval].
  Future<void> check({bool force = false}) {
    final last = _lastCheck;
    if (!force && last != null && _now().difference(last) < interval) {
      return Future<void>.value();
    }
    return _running ??= _check().whenComplete(() => _running = null);
  }

  Future<void> _check() async {
    _info ??= await _buildInfo();
    final info = _info;
    if (info == null) return;
    _lastCheck = _now();
    final Map<String, dynamic> response;
    try {
      response = await _apiClient.request(
        path: ApiEndpoints.legacyAction('app_status'),
        method: HttpMethod.get,
        query: {'platform': info.platform, 'build': '${info.build}'},
      );
    } catch (_) {
      return;
    }
    final level = switch (response['update']) {
      'required' => AppUpdateLevel.required,
      'recommended' => AppUpdateLevel.recommended,
      'none' => AppUpdateLevel.none,
      _ => null,
    };
    if (level == null) return;
    final storeUrl = _safeUrl(response['store_url']);
    final minBuild = _int(response['min_build']);
    final recommendedBuild = _int(response['recommended_build']);
    await _store.writeRequired(
      level == AppUpdateLevel.required ? minBuild : 0,
      storeUrl,
    );
    if (level == AppUpdateLevel.recommended) {
      final dismissed = await _store.readDismissed();
      final at = dismissed.at;
      _recommendationHidden =
          dismissed.build == recommendedBuild &&
          at != null &&
          _now().difference(at) < laterFor;
    }
    _set(
      AppUpdateState(
        level: level,
        storeUrl: storeUrl,
        recommendedBuild: recommendedBuild,
      ),
    );
  }

  /// "Later" on the recommendation card.
  Future<void> dismissRecommendation() async {
    if (_state.level != AppUpdateLevel.recommended) return;
    _recommendationHidden = true;
    notifyListeners();
    await _store.writeDismissed(_state.recommendedBuild, _now());
  }

  void _set(AppUpdateState next) {
    if (next == _state) {
      notifyListeners();
      return;
    }
    _state = next;
    notifyListeners();
  }

  static int _int(Object? value) => switch (value) {
    final int number when number > 0 => number,
    final String text => int.tryParse(text) ?? 0,
    _ => 0,
  };

  /// Only https links leave the app.
  static String _safeUrl(Object? value) {
    if (value is! String) return '';
    final uri = Uri.tryParse(value.trim());
    return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty
        ? uri.toString()
        : '';
  }
}
