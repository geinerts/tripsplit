class AppEnv {
  const AppEnv({
    required this.apiBaseUrl,
    required this.enableVerboseLogs,
    required this.enablePerformanceLogs,
    required this.apiRequestTimeout,
    required this.googleServerClientId,
    required this.monitoringDsn,
    required this.monitoringEnvironment,
    required this.releaseChannel,
    this.monitoringTraceSampleRateRaw = '0.0',
  });

  final String apiBaseUrl;
  final bool enableVerboseLogs;
  final bool enablePerformanceLogs;
  final Duration apiRequestTimeout;
  final String googleServerClientId;
  final String monitoringDsn;
  final String monitoringEnvironment;
  final String releaseChannel;
  final String monitoringTraceSampleRateRaw;

  double get monitoringTraceSampleRate =>
      double.tryParse(monitoringTraceSampleRateRaw.trim()) ?? 0.0;

  /// Build settings from `--dart-define` / `--dart-define-from-file`.
  ///
  /// Must stay `const`: `String.fromEnvironment` is only read at compile time in
  /// a const context. Outside one, every build (debug and release) got the
  /// defaults: release builds had no Sentry DSN, and a debug build with the
  /// staging define file still talked to production.
  static const AppEnv current = AppEnv(
    apiBaseUrl: String.fromEnvironment(
      'TRIPSPLIT_API_BASE_URL',
      defaultValue: 'https://splyto.eu',
    ),
    enableVerboseLogs: bool.fromEnvironment(
      'TRIPSPLIT_VERBOSE_LOGS',
      defaultValue: false,
    ),
    enablePerformanceLogs: bool.fromEnvironment(
      'TRIPSPLIT_PERF_LOGS',
      defaultValue: false,
    ),
    apiRequestTimeout: Duration(
      seconds: int.fromEnvironment(
        'TRIPSPLIT_API_TIMEOUT_SEC',
        defaultValue: 15,
      ),
    ),
    googleServerClientId: String.fromEnvironment(
      'TRIPSPLIT_GOOGLE_SERVER_CLIENT_ID',
      defaultValue: '126032869696-qvttfvd5p8sq0js3mms0kqfnbpbig0mm.apps.googleusercontent.com',
    ),
    monitoringDsn: String.fromEnvironment(
      'TRIPSPLIT_SENTRY_DSN',
      defaultValue: '',
    ),
    monitoringEnvironment: String.fromEnvironment(
      'TRIPSPLIT_MONITORING_ENV',
      defaultValue: '',
    ),
    releaseChannel: String.fromEnvironment(
      'TRIPSPLIT_RELEASE_CHANNEL',
      defaultValue: 'dev',
    ),
    monitoringTraceSampleRateRaw: String.fromEnvironment(
      'TRIPSPLIT_MONITORING_TRACE_SAMPLE_RATE',
      defaultValue: '0.0',
    ),
  );
}
