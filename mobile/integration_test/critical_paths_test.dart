// The main path a person takes in the app, against a real server: sign in, create a
// trip, add an expense, see it in the trip. Runs only against staging.
//
// Needs a define file with TRIPSPLIT_API_BASE_URL=https://staging.splyto.eu and a
// staging test account (TRIPSPLIT_TEST_EMAIL, TRIPSPLIT_TEST_PASSWORD). See
// integration_test/README.md.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tripsplit/core/config/app_env.dart';
import 'package:tripsplit/l10n/app_localizations.dart';
import 'package:tripsplit/main.dart' as app;

import 'support/flow.dart';

const _email = String.fromEnvironment('TRIPSPLIT_TEST_EMAIL');
const _password = String.fromEnvironment('TRIPSPLIT_TEST_PASSWORD');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final t = lookupAppLocalizations(const Locale('en'));

  testWidgets('sign in, create a trip, add an expense', (tester) async {
    final base = AppEnv.current.apiBaseUrl;
    if (!base.contains('staging.')) {
      fail(
        'Refusing to create test data on $base. Use the staging define file.',
      );
    }
    if (_email.isEmpty || _password.isEmpty) {
      fail('TRIPSPLIT_TEST_EMAIL and TRIPSPLIT_TEST_PASSWORD are required.');
    }
    final flow = AppFlow(tester);
    final stamp = DateTime.now().millisecondsSinceEpoch.toString();
    final tripName = 'UI trip $stamp';
    final note = 'UI coffee $stamp';

    app.main();
    await flow.signIn(t, email: _email, password: _password);

    // Create a trip from Home.
    await flow.openCreateTrip(t);
    await flow.chooseGroupTripIfAsked(t);
    await flow.enterText(
      find.byKey(const ValueKey('trip-form-name')),
      tripName,
      step: 'trip name',
    );
    await flow.pickTripDates();
    await flow.tap(
      find.byKey(const ValueKey('trip-form-submit')),
      step: 'save trip',
    );
    await flow.waitFor(flow.shownText(tripName), step: 'trip is created');
    await flow.tap(flow.shownText(tripName), step: 'open the trip');

    // Add an expense to it.
    await flow.openAddExpense(t);
    await flow.enterText(
      find.byKey(const ValueKey('expense-form-amount')),
      '12',
      step: 'amount',
    );
    await flow.pickExpenseCategory(t.expenseCategoryFood);
    await flow.enterText(
      find.byKey(const ValueKey('expense-form-note')),
      note,
      step: 'note',
    );
    await flow.tap(
      find.byKey(const ValueKey('expense-form-submit')),
      step: 'save expense',
    );
    await flow.waitFor(flow.shownText(note), step: 'expense is in the trip');
    expect(tester.takeException(), isNull);
  });
}
