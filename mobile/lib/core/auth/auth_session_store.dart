import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthSessionStore {
  AuthSessionStore({FlutterSecureStorage? storage})
    : _storage = storage ?? _secureStorage;

  // `resetOnError: false`: the store never deletes the session by itself
  // after a storage error. On iOS, flutter_secure_storage 11 also finds and
  // rewrites items saved with another Keychain accessibility.
  static const _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(resetOnError: false),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.unlocked_this_device,
    ),
  );

  static const String _accessTokenKey = 'trip_access_token_v1';
  static const String _accessExpiryKey = 'trip_access_expiry_epoch_ms_v1';
  static const String _refreshTokenKey = 'trip_refresh_token_v1';
  static const String _refreshExpiryKey = 'trip_refresh_expiry_epoch_ms_v1';
  static const String _sessionKey = 'trip_auth_session_v2';
  static const String _pendingLogoutsKey = 'trip_pending_logouts_v1';
  static const int _maxPendingLogouts = 5;

  final FlutterSecureStorage _storage;
  String? _memoryAccessToken;
  int _memoryAccessExpiryMs = 0;
  String? _memoryRefreshToken;
  int _memoryRefreshExpiryMs = 0;

  Future<void> saveFromAuthPayload(Map<String, dynamic> payload) async {
    final accessToken = (payload['access_token'] as String? ?? '').trim();
    final refreshToken = (payload['refresh_token'] as String? ?? '').trim();
    final accessExpiresInSec = _parsePositiveInt(
      payload['access_expires_in_sec'],
    );
    final refreshExpiresInSec = _parsePositiveInt(
      payload['refresh_expires_in_sec'],
    );

    if (accessToken.isEmpty ||
        refreshToken.isEmpty ||
        accessExpiresInSec <= 0 ||
        refreshExpiresInSec <= 0) {
      return;
    }

    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    final accessExpiryMs = now + accessExpiresInSec * 1000;
    final refreshExpiryMs = now + refreshExpiresInSec * 1000;

    // Tokens, expiry and verified account identity change as one secure record.
    await _storage.write(
      key: _sessionKey,
      value: jsonEncode({
        'access_token': accessToken,
        'access_expiry': accessExpiryMs,
        'refresh_token': refreshToken,
        'refresh_expiry': refreshExpiryMs,
        'user_id': _parsePositiveInt(payload['user_id']),
      }),
    );
    _memoryAccessToken = accessToken;
    _memoryAccessExpiryMs = accessExpiryMs;
    _memoryRefreshToken = refreshToken;
    _memoryRefreshExpiryMs = refreshExpiryMs;
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _accessExpiryKey);
    await _storage.delete(key: _refreshTokenKey);
    await _storage.delete(key: _refreshExpiryKey);
  }

  Future<String?> readValidAccessToken({
    Duration leeway = const Duration(seconds: 30),
  }) async {
    final record = await _readRecord();
    if (record != null) {
      return _validRecordToken(record, 'access', leeway);
    }
    final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
    final memoryAccess = _memoryAccessToken?.trim() ?? '';
    if (memoryAccess.isNotEmpty &&
        _isStillValid(
          expiryMs: _memoryAccessExpiryMs,
          nowMs: nowMs,
          leewayMs: leeway.inMilliseconds,
        )) {
      return memoryAccess;
    }

    final accessToken = (await _storage.read(key: _accessTokenKey) ?? '')
        .trim();
    if (accessToken.isEmpty) {
      return null;
    }

    final expiryRaw = (await _storage.read(key: _accessExpiryKey) ?? '').trim();
    final expiryMs = int.tryParse(expiryRaw) ?? 0;
    if (expiryMs <= 0) {
      return null;
    }

    if (!_isStillValid(
      expiryMs: expiryMs,
      nowMs: nowMs,
      leewayMs: leeway.inMilliseconds,
    )) {
      return null;
    }

    _memoryAccessToken = accessToken;
    _memoryAccessExpiryMs = expiryMs;
    return accessToken;
  }

  Future<String?> readValidRefreshToken({
    Duration leeway = const Duration(minutes: 1),
  }) async {
    final record = await _readRecord();
    if (record != null) {
      return _validRecordToken(record, 'refresh', leeway);
    }
    final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
    final memoryRefresh = _memoryRefreshToken?.trim() ?? '';
    if (memoryRefresh.isNotEmpty &&
        _isStillValid(
          expiryMs: _memoryRefreshExpiryMs,
          nowMs: nowMs,
          leewayMs: leeway.inMilliseconds,
        )) {
      return memoryRefresh;
    }

    final refreshToken = (await _storage.read(key: _refreshTokenKey) ?? '')
        .trim();
    if (refreshToken.isEmpty) {
      return null;
    }

    final expiryRaw = (await _storage.read(key: _refreshExpiryKey) ?? '')
        .trim();
    final expiryMs = int.tryParse(expiryRaw) ?? 0;
    if (expiryMs <= 0) {
      return null;
    }

    if (!_isStillValid(
      expiryMs: expiryMs,
      nowMs: nowMs,
      leewayMs: leeway.inMilliseconds,
    )) {
      return null;
    }

    _memoryRefreshToken = refreshToken;
    _memoryRefreshExpiryMs = expiryMs;
    return refreshToken;
  }

  Future<void> clear() async {
    _memoryAccessToken = null;
    _memoryAccessExpiryMs = 0;
    _memoryRefreshToken = null;
    _memoryRefreshExpiryMs = 0;
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _accessExpiryKey);
    await _storage.delete(key: _refreshTokenKey);
    await _storage.delete(key: _refreshExpiryKey);
    await _storage.delete(key: _sessionKey);
  }

  /// A logout the server has not confirmed yet (offline, server error): kept
  /// after [clear] so it can be sent again later and the server ends that
  /// session and switches the device's push token off.
  Future<void> savePendingLogout({
    required String refreshToken,
    String? pushToken,
  }) async {
    final token = refreshToken.trim();
    if (token.isEmpty) return;
    final pending = await readPendingLogouts();
    pending.removeWhere((entry) => entry.refreshToken == token);
    pending.add(PendingLogout(refreshToken: token, pushToken: pushToken));
    await _writePendingLogouts(
      pending.length > _maxPendingLogouts
          ? pending.sublist(pending.length - _maxPendingLogouts)
          : pending,
    );
  }

  Future<List<PendingLogout>> readPendingLogouts() async {
    final raw = await _storage.read(key: _pendingLogoutsKey);
    if (raw == null || raw.isEmpty) return <PendingLogout>[];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return <PendingLogout>[];
      return [
        for (final item in decoded)
          if (item is Map && item['refresh_token'] is String)
            PendingLogout(
              refreshToken: item['refresh_token'] as String,
              pushToken: item['push_token'] as String?,
            ),
      ];
    } catch (_) {
      return <PendingLogout>[];
    }
  }

  Future<void> removePendingLogout(String refreshToken) async {
    final pending = await readPendingLogouts();
    pending.removeWhere((entry) => entry.refreshToken == refreshToken);
    await _writePendingLogouts(pending);
  }

  Future<void> _writePendingLogouts(List<PendingLogout> pending) async {
    if (pending.isEmpty) {
      await _storage.delete(key: _pendingLogoutsKey);
      return;
    }
    await _storage.write(
      key: _pendingLogoutsKey,
      value: jsonEncode([
        for (final entry in pending)
          {
            'refresh_token': entry.refreshToken,
            if (entry.pushToken != null && entry.pushToken!.isNotEmpty)
              'push_token': entry.pushToken,
          },
      ]),
    );
  }

  /// Everything this store keeps, including logouts still waiting to be sent.
  /// For a reinstalled app, whose Keychain outlived the uninstall.
  Future<void> clearAll() async {
    await clear();
    await _storage.delete(key: _pendingLogoutsKey);
  }

  Future<Map<String, dynamic>?> _readRecord() async {
    final raw = await _storage.read(key: _sessionKey);
    if (raw == null) return null;
    try {
      final value = jsonDecode(raw);
      return value is Map<String, dynamic> ? value : <String, dynamic>{};
    } catch (_) {
      // A damaged new record must not fall back to a previous account's keys.
      return <String, dynamic>{};
    }
  }

  String? _validRecordToken(
    Map<String, dynamic> record,
    String kind,
    Duration leeway,
  ) {
    final token = record['${kind}_token'];
    final expiry = record['${kind}_expiry'];
    if (token is! String || token.isEmpty || expiry is! int) return null;
    if (!_isStillValid(
      expiryMs: expiry,
      nowMs: DateTime.now().toUtc().millisecondsSinceEpoch,
      leewayMs: leeway.inMilliseconds,
    )) {
      return null;
    }
    return token;
  }

  Future<int?> readAccountOwner() async {
    final record = await _readRecord();
    if (record == null) return null;
    final id = _parsePositiveInt(record['user_id']);
    return id > 0 ? id : null;
  }

  bool _isStillValid({
    required int expiryMs,
    required int nowMs,
    required int leewayMs,
  }) {
    if (expiryMs <= 0) {
      return false;
    }
    return nowMs < (expiryMs - leewayMs);
  }

  int _parsePositiveInt(dynamic value) {
    if (value is int && value > 0) {
      return value;
    }
    if (value is num && value > 0) {
      return value.toInt();
    }
    if (value is String) {
      final parsed = int.tryParse(value.trim());
      if (parsed != null && parsed > 0) {
        return parsed;
      }
    }
    return 0;
  }
}

class PendingLogout {
  const PendingLogout({required this.refreshToken, this.pushToken});

  final String refreshToken;
  final String? pushToken;
}
