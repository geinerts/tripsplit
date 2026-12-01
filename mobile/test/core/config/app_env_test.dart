import 'package:flutter_test/flutter_test.dart';
import 'package:tripsplit/core/config/app_env.dart';

void main() {
  test('build settings are read at compile time', () {
    // Does not compile unless AppEnv.current is const. Outside a const context
    // String.fromEnvironment ignores --dart-define, so release builds lost the
    // Sentry DSN and debug builds lost the API address.
    const env = AppEnv.current;
    expect(env.apiBaseUrl, startsWith('https://'));
    expect(env.monitoringTraceSampleRate, inInclusiveRange(0.0, 1.0));
  });
}
