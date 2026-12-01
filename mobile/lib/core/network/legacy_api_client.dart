import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../auth/auth_session_store.dart';
import '../auth/account_data_session.dart';
import '../auth/device_token_store.dart';
import '../errors/api_exception.dart';
import '../monitoring/app_monitoring.dart';
import '../perf/perf_monitor.dart';
import 'api_client.dart';
import 'api_endpoints.dart';
import 'http_method.dart';

class LegacyApiClient implements SlowApiClient {
  LegacyApiClient({
    required String baseUrl,
    required this._tokenStore,
    required this._authSessionStore,
    required this._enableVerboseLogs,
    required this._requestTimeout,
    http.Client? httpClient,
    this._isOffline,
    this._onNetworkFailure,
  }) : _baseUrl = _ensureTrailingSlash(baseUrl),
       _httpClient = httpClient ?? http.Client();

  final Future<bool> Function()? _isOffline;
  final void Function()? _onNetworkFailure;
  final String _baseUrl;
  final DeviceTokenStore _tokenStore;
  final AuthSessionStore _authSessionStore;
  final bool _enableVerboseLogs;
  final Duration _requestTimeout;
  final http.Client _httpClient;
  final Random _requestIdRandom = Random();
  Future<bool>? _refreshInFlight;
  Future<void>? _revocationInFlight;
  bool _sessionRevoked = false;
  int _sessionGeneration = 0;
  final Set<Future<void>> _pendingAuthWrites = <Future<void>>{};
  bool _sessionInvalidationReported = false;

  /// Called once when the server rejects this session for good, for example
  /// after the account was deleted. Network failures never trigger it.
  Future<void> Function()? onSessionInvalidated;

  @override
  Future<Map<String, dynamic>> request({
    required String path,
    required HttpMethod method,
    Map<String, dynamic>? query,
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) async {
    AccountDataSession.boundLease?.check();
    if (await _isOffline?.call() == true) {
      AccountDataSession.boundLease?.check();
      throw const ApiException('Network unavailable.', isNetworkError: true);
    }
    AccountDataSession.boundLease?.check();
    return _requestWithOptionalRefresh(
      path: path,
      method: method,
      query: query,
      body: body,
      headers: headers,
      allowRefreshRetry: true,
    );
  }

  @override
  Future<Map<String, dynamic>> requestSlow({
    required String path,
    required HttpMethod method,
    required Duration timeout,
    Map<String, dynamic>? body,
  }) async {
    AccountDataSession.boundLease?.check();
    if (await _isOffline?.call() == true) {
      AccountDataSession.boundLease?.check();
      throw const ApiException('Network unavailable.', isNetworkError: true);
    }
    AccountDataSession.boundLease?.check();
    return _requestWithOptionalRefresh(
      path: path,
      method: method,
      body: body,
      allowRefreshRetry: true,
      timeout: timeout,
      timeoutMeansOffline: false,
    );
  }

  @override
  Future<void> revokeCurrentSession({String? pushToken}) {
    return _revocationInFlight ??= _revokeCurrentSession(pushToken)
        .whenComplete(() {
          // Local logout remains a boundary even when remote revocation fails.
          _sessionRevoked = true;
          _revocationInFlight = null;
        });
  }

  Future<void> _revokeCurrentSession(String? pushToken) async {
    // Let rotation finish before selecting the token to revoke.
    _sessionGeneration++;
    await _refreshInFlight;
    await Future.wait(_pendingAuthWrites.toList());
    final refreshToken = await _authSessionStore.readValidRefreshToken(
      leeway: Duration.zero,
    );
    if (refreshToken == null || refreshToken.isEmpty) {
      _sessionRevoked = true;
      return;
    }

    try {
      await _sendLogout(refreshToken: refreshToken, pushToken: pushToken);
    } catch (_) {
      // Sent again later (retryPendingLogouts), so the server still ends the
      // session and stops pushes to this device.
      try {
        await _authSessionStore.savePendingLogout(
          refreshToken: refreshToken,
          pushToken: pushToken,
        );
      } catch (_) {
        // Best effort: the local sign-out goes ahead either way.
      }
      rethrow;
    }
    _sessionRevoked = true;
  }

  /// Sends logouts the server has not confirmed yet. Safe to call any time;
  /// a logout that fails again stays for the next call.
  Future<void> retryPendingLogouts() async {
    final pending = await _authSessionStore.readPendingLogouts();
    for (final entry in pending) {
      try {
        await _sendLogout(
          refreshToken: entry.refreshToken,
          pushToken: entry.pushToken,
        );
        await _authSessionStore.removePendingLogout(entry.refreshToken);
      } catch (_) {
        return;
      }
    }
  }

  Future<void> _sendLogout({
    required String refreshToken,
    String? pushToken,
  }) async {
    final requestId = _nextRequestId();
    final uri = _buildUri(
      path: ApiEndpoints.legacyAction(ApiEndpoints.legacyLogoutSessionAction),
    );
    final response = await _sendJsonRequest(
      uri: uri,
      method: HttpMethod.post,
      requestId: requestId,
      body: <String, dynamic>{
        'refresh_token': refreshToken,
        if (pushToken != null && pushToken.trim().isNotEmpty)
          'push_token': pushToken.trim(),
      },
    );
    final payload = _parsePayload(response, requestId: requestId);
    if (response.statusCode < 200 ||
        response.statusCode >= 300 ||
        payload['ok'] != true) {
      throw ApiException(
        _errorMessage(payload, response.statusCode),
        statusCode: response.statusCode,
        requestId: _responseRequestId(response) ?? requestId,
        code: _errorCode(payload),
      );
    }
  }

  Future<Map<String, dynamic>> _requestWithOptionalRefresh({
    required String path,
    required HttpMethod method,
    required bool allowRefreshRetry,
    Map<String, dynamic>? query,
    Map<String, dynamic>? body,
    Map<String, String>? headers,
    Duration? timeout,
    bool timeoutMeansOffline = true,
  }) async {
    final generation = _sessionGeneration;
    AccountDataSession.boundLease?.check();
    if (_revocationInFlight != null ||
        (_sessionRevoked && !_isPublicAuthRequest(path))) {
      throw const ApiException('Session ended. Please sign in again.');
    }
    final metricPath = _metricNameForPath(path);
    final requestWatch = Stopwatch()..start();
    var requestId = _nextRequestId();
    final trace = PerfMonitor.start('api.${method.name}.$metricPath');
    try {
      if (allowRefreshRetry && _shouldTryRefresh(path)) {
        await _tryRefreshBeforeRequest();
      }
      _checkSessionGeneration(generation);

      final uri = _buildUri(path: path, query: query);
      if (_enableVerboseLogs) {
        debugPrint('[API] ${method.name.toUpperCase()} $uri');
      }

      final response = await _sendJsonRequest(
        uri: uri,
        method: method,
        body: body,
        headers: headers,
        requestId: requestId,
        sessionGeneration: generation,
        timeout: timeout,
        timeoutMeansOffline: timeoutMeansOffline,
      );
      _checkSessionGeneration(generation);
      AccountDataSession.boundLease?.check();
      requestId = _responseRequestId(response) ?? requestId;
      final payload = _parsePayload(response, requestId: requestId);
      final ok = payload['ok'] == true;

      if (!ok || response.statusCode < 200 || response.statusCode >= 300) {
        final errorCode = _errorCode(payload);
        final accountBlocked = _shouldClearAuthSessionForCode(errorCode);
        if (accountBlocked) {
          await _authSessionStore.clear();
          if (!_isPublicAuthRequest(path)) {
            await _reportSessionInvalidated(generation);
          }
        }
        final canRetry =
            allowRefreshRetry &&
            _isUnauthorizedResponse(response: response, payload: payload) &&
            _shouldTryRefresh(path);
        if (canRetry) {
          final refreshed = await _refreshAccessSession();
          AccountDataSession.boundLease?.check();
          if (refreshed) {
            trace.stop(success: false, statusCode: response.statusCode);
            // Not awaited on purpose: the retry records its own metrics and
            // crash report, so its errors must not pass through the catch
            // blocks below a second time.
            // ignore: unawaited_return_in_try_block
            return _requestWithOptionalRefresh(
              path: path,
              method: method,
              query: query,
              body: body,
              headers: headers,
              allowRefreshRetry: false,
              timeout: timeout,
              timeoutMeansOffline: timeoutMeansOffline,
            );
          }
          // A kept refresh token means a temporary failure, such as no network.
          final remaining = await _authSessionStore.readValidRefreshToken();
          if (remaining == null || remaining.isEmpty) {
            await _reportSessionInvalidated(generation);
          }
        }

        trace.stop(success: false, statusCode: response.statusCode);
        throw ApiException(
          _errorMessage(payload, response.statusCode),
          statusCode: response.statusCode,
          requestId: requestId,
          code: errorCode,
        );
      }

      await _captureAuthPayload(payload);
      _checkSessionGeneration(generation);
      if (payload['auth'] is Map) {
        _sessionRevoked = false;
        _sessionInvalidationReported = false;
      }
      trace.stop(success: true, statusCode: response.statusCode);
      AppMonitoring.recordApiRequest(
        endpoint: metricPath,
        method: method.name,
        durationMs: requestWatch.elapsedMilliseconds,
        statusCode: response.statusCode,
        requestId: requestId,
      );
      return payload;
    } on ApiException catch (error) {
      trace.stop(success: false, statusCode: error.statusCode);
      final resolvedRequestId = error.requestId ?? requestId;
      final isTimeout = error.message.toLowerCase().contains('timeout');
      AppMonitoring.recordApiRequest(
        endpoint: metricPath,
        method: method.name,
        durationMs: requestWatch.elapsedMilliseconds,
        statusCode: error.statusCode,
        isNetworkError: error.isNetworkError,
        isTimeout: isTimeout,
        requestId: resolvedRequestId,
      );

      // Only server faults go to crash reports. Being offline, timeouts and an
      // expired session (401) are normal on a trip and would only be noise.
      if (!error.isNetworkError && (error.statusCode ?? 0) >= 500) {
        unawaited(
          AppMonitoring.captureHandledException(
            error,
            stackTrace: StackTrace.current,
            origin: 'api_client',
            extras: <String, Object?>{
              'path': metricPath,
              'method': method.name.toUpperCase(),
              'status_code': error.statusCode,
              'is_network_error': error.isNetworkError,
              'is_timeout': isTimeout,
              'request_id': resolvedRequestId,
            },
          ),
        );
      }
      rethrow;
    } catch (_) {
      trace.stop(success: false);
      rethrow;
    }
  }

  Future<http.Response> _sendJsonRequest({
    required Uri uri,
    required HttpMethod method,
    required String requestId,
    Map<String, dynamic>? body,
    Map<String, String>? headers,
    int? sessionGeneration,
    Duration? timeout,
    bool timeoutMeansOffline = true,
  }) async {
    // A failed refresh may have just established that the network is down.
    if (await _isOffline?.call() == true) {
      AccountDataSession.boundLease?.check();
      throw const ApiException('Network unavailable.', isNetworkError: true);
    }
    final mergedHeaders = await _buildAuthHeaders(
      extra: headers,
      requestId: requestId,
    );
    AccountDataSession.boundLease?.check();
    if (sessionGeneration != null) {
      _checkSessionGeneration(sessionGeneration);
    }
    Object? requestBody;
    if (_methodHasBody(method)) {
      mergedHeaders['Content-Type'] = 'application/json';
      requestBody = jsonEncode(body ?? <String, dynamic>{});
    }

    try {
      return await _send(
        uri: uri,
        method: method,
        headers: mergedHeaders,
        body: requestBody,
        timeout: timeout,
      );
    } on SocketException {
      _onNetworkFailure?.call();
      throw ApiException(
        'Network unavailable.',
        isNetworkError: true,
        requestId: requestId,
      );
    } on http.ClientException {
      _onNetworkFailure?.call();
      throw ApiException(
        'Network unavailable.',
        isNetworkError: true,
        requestId: requestId,
      );
    } on TimeoutException {
      if (timeoutMeansOffline) _onNetworkFailure?.call();
      throw ApiException(
        'Network timeout.',
        isNetworkError: true,
        requestId: requestId,
      );
    }
  }

  Future<Map<String, String>> _buildAuthHeaders({
    Map<String, String>? extra,
    required String requestId,
  }) async {
    final token = await _tokenStore.getOrCreateToken();
    final headers = <String, String>{
      'Accept': 'application/json',
      'X-Device-Token': token,
      'X-Request-Id': requestId,
      'X-Client-Request-Id': requestId,
      ...?extra,
    };

    final accessToken = await _authSessionStore.readValidAccessToken();
    if (accessToken != null && accessToken.isNotEmpty) {
      headers['Authorization'] = 'Bearer $accessToken';
    }
    return headers;
  }

  Future<void> _captureAuthPayload(Map<String, dynamic> payload) async {
    final auth = payload['auth'];
    if (auth is Map) {
      final authPayload = <String, dynamic>{};
      auth.forEach((key, value) {
        authPayload['$key'] = value;
      });
      final me = payload['me'];
      if (me is Map && me['id'] is num) {
        authPayload['user_id'] = (me['id'] as num).toInt();
      }
      final write = _authSessionStore.saveFromAuthPayload(authPayload);
      _pendingAuthWrites.add(write);
      try {
        await write;
      } finally {
        _pendingAuthWrites.remove(write);
      }
    }
  }

  Future<void> _tryRefreshBeforeRequest() async {
    final access = await _authSessionStore.readValidAccessToken();
    if (access != null && access.isNotEmpty) {
      return;
    }

    final refresh = await _authSessionStore.readValidRefreshToken();
    if (refresh == null || refresh.isEmpty) {
      return;
    }

    await _refreshAccessSession();
  }

  bool _isUnauthorizedResponse({
    required http.Response response,
    required Map<String, dynamic> payload,
  }) {
    if (response.statusCode != 401) {
      return false;
    }
    final errorText = (payload['error'] as String? ?? '').toLowerCase();
    if (errorText.contains('email or password')) {
      return false;
    }
    return true;
  }

  bool _shouldTryRefresh(String path) {
    final normalized = path.toLowerCase();
    if (normalized.contains('action=refresh_session')) {
      return false;
    }
    if (normalized.contains('action=login')) {
      return false;
    }
    if (normalized.contains('action=register')) {
      return false;
    }
    if (normalized.contains('action=social_auth')) {
      return false;
    }
    return true;
  }

  bool _isPublicAuthRequest(String path) {
    final action = Uri.tryParse(path)?.queryParameters['action'];
    return const <String>{
      'login',
      'social_auth',
      'register',
      'register_proof',
      'forgot_password',
      'request_email_verification_link',
    }.contains(action);
  }

  Future<bool> _refreshAccessSession() {
    if (_revocationInFlight != null || _sessionRevoked) {
      return Future<bool>.value(false);
    }
    final inFlight = _refreshInFlight;
    if (inFlight != null) {
      return inFlight;
    }

    final next = _refreshAccessSessionInner();
    _refreshInFlight = next;
    return next.whenComplete(() {
      _refreshInFlight = null;
    });
  }

  Future<void> _reportSessionInvalidated(int generation) async {
    if (_sessionInvalidationReported ||
        _sessionRevoked ||
        _revocationInFlight != null ||
        generation != _sessionGeneration) {
      return;
    }
    _sessionInvalidationReported = true;
    try {
      await onSessionInvalidated?.call();
    } catch (_) {
      // The caller still receives the original API error.
    }
  }

  void _checkSessionGeneration(int generation) {
    if (generation != _sessionGeneration || _revocationInFlight != null) {
      throw const ApiException('Session changed. Please try again.');
    }
  }

  Future<bool> _refreshAccessSessionInner() async {
    final refreshToken = await _authSessionStore.readValidRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      return false;
    }
    const metricPath = ApiEndpoints.legacyRefreshSessionAction;
    final requestWatch = Stopwatch()..start();
    var requestId = _nextRequestId();
    final trace = PerfMonitor.start('api.post.refresh_session');

    final uri = _buildUri(
      path: ApiEndpoints.legacyAction(ApiEndpoints.legacyRefreshSessionAction),
    );

    http.Response response;
    try {
      response = await _httpClient
          .post(
            uri,
            headers: await _buildAuthHeaders(
              extra: <String, String>{'Content-Type': 'application/json'},
              requestId: requestId,
            ),
            body: jsonEncode(<String, dynamic>{'refresh_token': refreshToken}),
          )
          .timeout(_requestTimeout);
      requestId = _responseRequestId(response) ?? requestId;
    } on SocketException {
      _onNetworkFailure?.call();
      trace.stop(success: false);
      AppMonitoring.recordApiRequest(
        endpoint: metricPath,
        method: HttpMethod.post.name,
        durationMs: requestWatch.elapsedMilliseconds,
        isNetworkError: true,
        requestId: requestId,
      );
      return false;
    } on http.ClientException {
      _onNetworkFailure?.call();
      trace.stop(success: false);
      AppMonitoring.recordApiRequest(
        endpoint: metricPath,
        method: HttpMethod.post.name,
        durationMs: requestWatch.elapsedMilliseconds,
        isNetworkError: true,
        requestId: requestId,
      );
      return false;
    } on TimeoutException {
      _onNetworkFailure?.call();
      trace.stop(success: false);
      AppMonitoring.recordApiRequest(
        endpoint: metricPath,
        method: HttpMethod.post.name,
        durationMs: requestWatch.elapsedMilliseconds,
        isNetworkError: true,
        isTimeout: true,
        requestId: requestId,
      );
      return false;
    }

    Map<String, dynamic> payload;
    try {
      payload = _parsePayload(response, requestId: requestId);
    } on ApiException catch (error) {
      trace.stop(success: false, statusCode: response.statusCode);
      final resolvedRequestId = error.requestId ?? requestId;
      AppMonitoring.recordApiRequest(
        endpoint: metricPath,
        method: HttpMethod.post.name,
        durationMs: requestWatch.elapsedMilliseconds,
        statusCode: error.statusCode ?? response.statusCode,
        isNetworkError: error.isNetworkError,
        isTimeout: error.message.toLowerCase().contains('timeout'),
        requestId: resolvedRequestId,
      );
      return false;
    }

    final ok = payload['ok'] == true;
    if (response.statusCode >= 200 && response.statusCode < 300 && ok) {
      await _captureAuthPayload(payload);
      trace.stop(success: true, statusCode: response.statusCode);
      AppMonitoring.recordApiRequest(
        endpoint: metricPath,
        method: HttpMethod.post.name,
        durationMs: requestWatch.elapsedMilliseconds,
        statusCode: response.statusCode,
        requestId: requestId,
      );
      return true;
    }

    if (response.statusCode == 401 || response.statusCode == 400) {
      await _authSessionStore.clear();
    } else if (_shouldClearAuthSessionForCode(_errorCode(payload))) {
      await _authSessionStore.clear();
    }
    trace.stop(success: false, statusCode: response.statusCode);
    AppMonitoring.recordApiRequest(
      endpoint: metricPath,
      method: HttpMethod.post.name,
      durationMs: requestWatch.elapsedMilliseconds,
      statusCode: response.statusCode,
      requestId: requestId,
    );
    return false;
  }

  Map<String, dynamic> _parsePayload(
    http.Response response, {
    String? requestId,
  }) {
    try {
      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Response is not a JSON object.');
      }
      return decoded;
    } on FormatException {
      throw ApiException(
        'Server returned invalid JSON.',
        statusCode: response.statusCode,
        requestId: requestId,
      );
    }
  }

  Uri _buildUri({required String path, Map<String, dynamic>? query}) {
    final relative = path.startsWith('/') ? path.substring(1) : path;
    final baseUri = Uri.parse(_baseUrl);
    final resolved = baseUri.resolve(relative);

    if (query == null || query.isEmpty) {
      return resolved;
    }

    final current = Map<String, String>.from(resolved.queryParameters);
    query.forEach((key, value) {
      if (value != null) {
        current[key] = '$value';
      }
    });

    return resolved.replace(queryParameters: current);
  }

  Future<http.Response> _send({
    required Uri uri,
    required HttpMethod method,
    required Map<String, String> headers,
    Object? body,
    Duration? timeout,
  }) {
    late final Future<http.Response> request;
    switch (method) {
      case HttpMethod.get:
        request = _httpClient.get(uri, headers: headers);
        break;
      case HttpMethod.post:
        request = _httpClient.post(uri, headers: headers, body: body);
        break;
      case HttpMethod.put:
        request = _httpClient.put(uri, headers: headers, body: body);
        break;
      case HttpMethod.patch:
        request = _httpClient.patch(uri, headers: headers, body: body);
        break;
      case HttpMethod.delete:
        request = _httpClient.delete(uri, headers: headers, body: body);
        break;
    }
    return request.timeout(timeout ?? _requestTimeout);
  }

  static String _ensureTrailingSlash(String value) {
    return value.endsWith('/') ? value : '$value/';
  }

  static bool _methodHasBody(HttpMethod method) {
    return method == HttpMethod.post ||
        method == HttpMethod.put ||
        method == HttpMethod.patch ||
        method == HttpMethod.delete;
  }

  static String _errorMessage(Map<String, dynamic> payload, int statusCode) {
    final raw = payload['error'];
    if (raw is String && raw.trim().isNotEmpty) {
      return raw.trim();
    }
    return 'HTTP $statusCode';
  }

  static String? _errorCode(Map<String, dynamic> payload) {
    final raw = payload['code'];
    if (raw is! String) {
      return null;
    }
    final value = raw.trim();
    return value.isEmpty ? null : value;
  }

  static bool _shouldClearAuthSessionForCode(String? code) {
    if (code == null) {
      return false;
    }
    final normalized = code.trim().toUpperCase();
    return normalized == 'ACCOUNT_DEACTIVATED' ||
        normalized == 'ACCOUNT_DELETED' ||
        normalized == 'EMAIL_NOT_VERIFIED';
  }

  String _metricNameForPath(String path) {
    final match = RegExp(
      r'action=([a-z0-9_]+)',
      caseSensitive: false,
    ).firstMatch(path);
    if (match != null) {
      return match.group(1) ?? 'unknown';
    }
    final normalized = path.trim().toLowerCase();
    if (normalized.isEmpty) {
      return 'empty';
    }
    return normalized.replaceAll(RegExp(r'[^a-z0-9_.-]+'), '_');
  }

  String _nextRequestId() {
    final timePart = DateTime.now()
        .toUtc()
        .microsecondsSinceEpoch
        .toRadixString(36);
    final randomPart = _requestIdRandom.nextInt(1 << 32).toRadixString(36);
    return 'rid_${timePart}_$randomPart';
  }

  String? _responseRequestId(http.Response response) {
    final requestId = _headerValue(response.headers, 'x-request-id');
    if (requestId != null && requestId.trim().isNotEmpty) {
      return requestId.trim();
    }
    final clientRequestId = _headerValue(
      response.headers,
      'x-client-request-id',
    );
    if (clientRequestId != null && clientRequestId.trim().isNotEmpty) {
      return clientRequestId.trim();
    }
    return null;
  }

  String? _headerValue(Map<String, String> headers, String targetLowerCase) {
    for (final entry in headers.entries) {
      if (entry.key.toLowerCase() == targetLowerCase) {
        return entry.value;
      }
    }
    return null;
  }
}
