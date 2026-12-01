// Starts the app, signs in (past the Quick Start guide) and opens notifications.
// Without test credentials it only checks that the app reaches the sign-in screen.
// See integration_test/README.md.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tripsplit/core/ui/test_keys.dart';
import 'package:tripsplit/l10n/app_localizations.dart';
import 'package:tripsplit/main.dart' as app;

import 'support/flow.dart';

const _testEmail = String.fromEnvironment('TRIPSPLIT_TEST_EMAIL');
const _testPassword = String.fromEnvironment('TRIPSPLIT_TEST_PASSWORD');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final t = lookupAppLocalizations(const Locale('en'));

  testWidgets('boots app and opens notifications safely', (tester) async {
    final flow = AppFlow(tester);
    app.main();

    if (_testEmail.isEmpty || _testPassword.isEmpty) {
      await flow.reachSignIn(t);
      return;
    }

    await flow.signIn(t, email: _testEmail, password: _testPassword);
    await flow.tap(
      find.byKey(const ValueKey(AppTestKeys.shellNotificationsButton)),
      step: 'notifications',
    );
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 250));
    }
    expect(tester.takeException(), isNull);
  });
}
