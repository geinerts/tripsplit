import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tripsplit/core/auth/auth_session_store.dart';

/// One Keychain: [strict] finds only items saved with the store's
/// accessibility, like flutter_secure_storage 10; [any] finds every item, like
/// version 9 did.
class _Keychain {
  final Map<String, ({String value, bool matches})> items = {};
}

class _Storage implements FlutterSecureStorage {
  _Storage(this.keychain, {required this.strict});

  final _Keychain keychain;
  final bool strict;

  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    final item = keychain.items[key];
    if (item == null || (strict && !item.matches)) return null;
    return item.value;
  }

  @override
  Future<void> write({
    required String key,
    required String? value,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    final existing = keychain.items[key];
    if (existing != null && !existing.matches) {
      throw StateError('duplicate item with another accessibility');
    }
    keychain.items[key] = (value: value!, matches: true);
  }

  @override
  Future<void> delete({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    keychain.items.remove(key);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test(
    'a session saved with another Keychain accessibility still signs in and is saved again',
    () async {
      final keychain = _Keychain();
      final expiry = DateTime.now()
          .add(const Duration(hours: 2))
          .millisecondsSinceEpoch;
      keychain.items['trip_auth_session_v2'] = (
        value:
            '{"access_token":"access-7","access_expiry":$expiry,'
            '"refresh_token":"refresh-7","refresh_expiry":$expiry,"user_id":7}',
        matches: false,
      );
      final store = AuthSessionStore(
        storage: _Storage(keychain, strict: true),
        anyAccessibilityStorage: _Storage(keychain, strict: false),
      );

      expect(await store.readAccountOwner(), 7);
      expect(await store.readValidAccessToken(), 'access-7');
      expect(await store.readValidRefreshToken(), 'refresh-7');
      expect(keychain.items['trip_auth_session_v2']!.matches, isTrue);

      await store.saveFromAuthPayload({
        'user_id': 7,
        'access_token': 'access-8',
        'refresh_token': 'refresh-8',
        'access_expires_in_sec': 3600,
        'refresh_expires_in_sec': 7200,
      });
      expect(await store.readValidAccessToken(), 'access-8');
    },
  );

  test('a signed-out device stays signed out', () async {
    final keychain = _Keychain();
    final store = AuthSessionStore(
      storage: _Storage(keychain, strict: true),
      anyAccessibilityStorage: _Storage(keychain, strict: false),
    );
    expect(await store.readAccountOwner(), isNull);
    expect(await store.readValidAccessToken(), isNull);
    expect(await store.readValidRefreshToken(), isNull);
    expect(keychain.items, isEmpty);
  });
}
