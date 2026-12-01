import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tripsplit/core/auth/auth_session_store.dart';
import 'package:tripsplit/core/auth/reinstall_session_guard.dart';

Map<String, dynamic> _payload() => {
  'user_id': 7,
  'access_token': 'access-7',
  'refresh_token': 'refresh-7',
  'access_expires_in_sec': 3600,
  'refresh_expires_in_sec': 7200,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  test('a reinstall (empty preferences) clears the Keychain session', () async {
    SharedPreferences.setMockInitialValues({});
    final store = AuthSessionStore();
    await store.saveFromAuthPayload(_payload());
    await store.savePendingLogout(refreshToken: 'older-session');

    await ReinstallSessionGuard(AuthSessionStore()).run();

    final after = AuthSessionStore();
    expect(await after.readAccountOwner(), isNull);
    expect(await after.readValidRefreshToken(), isNull);
    expect(await after.readPendingLogouts(), isEmpty);
  });

  test('an update keeps the session', () async {
    SharedPreferences.setMockInitialValues({'trip_device_token_v1': 'a' * 64});
    await AuthSessionStore().saveFromAuthPayload(_payload());

    await ReinstallSessionGuard(AuthSessionStore()).run();

    expect(await AuthSessionStore().readAccountOwner(), 7);
  });

  test('it runs once per install', () async {
    SharedPreferences.setMockInitialValues({});
    await ReinstallSessionGuard(AuthSessionStore()).run();
    // Signing in after the first launch must not be undone by a later launch.
    await AuthSessionStore().saveFromAuthPayload(_payload());

    await ReinstallSessionGuard(AuthSessionStore()).run();

    expect(await AuthSessionStore().readAccountOwner(), 7);
  });
}
