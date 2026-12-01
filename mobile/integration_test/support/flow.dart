import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tripsplit/core/ui/test_keys.dart';
import 'package:tripsplit/l10n/app_localizations.dart';

/// Steps through the real app against a real server. Waits by pumping frames
/// (the app keeps animating, so pumpAndSettle would never finish) and, when a
/// step fails, says which texts were on screen.
class AppFlow {
  AppFlow(this.tester);

  final WidgetTester tester;

  static const _step = Duration(milliseconds: 250);

  bool _exists(Finder finder) => finder.evaluate().isNotEmpty;

  Never _fail(String step, String what) {
    final texts = find
        .byType(Text)
        .evaluate()
        .map((e) {
          final text = e.widget as Text;
          return text.data ?? text.textSpan?.toPlainText() ?? '';
        })
        .where((text) => text.trim().isNotEmpty)
        .toSet()
        .take(40)
        .join(' | ');
    fail('Step "$step": $what. On screen: $texts');
  }

  /// Pumps until one of [finders] shows; returns its index.
  Future<int> waitForAny(
    List<Finder> finders, {
    required String step,
    Duration timeout = const Duration(seconds: 45),
  }) async {
    final end = DateTime.now().add(timeout);
    while (DateTime.now().isBefore(end)) {
      await tester.pump(_step);
      for (var i = 0; i < finders.length; i++) {
        if (_exists(finders[i])) return i;
      }
    }
    _fail(step, 'nothing expected appeared within ${timeout.inSeconds} s');
  }

  Future<void> waitFor(
    Finder finder, {
    required String step,
    Duration timeout = const Duration(seconds: 45),
  }) => waitForAny([finder], step: step, timeout: timeout);

  Future<void> tap(Finder finder, {required String step}) async {
    await waitFor(finder.hitTestable(), step: step);
    await tester.tap(finder.hitTestable().first);
    await tester.pump(_step);
  }

  Future<void> tapFirst(Finder finder, {required String step}) =>
      tap(finder, step: step);

  Future<void> enterText(
    Finder finder,
    String text, {
    required String step,
  }) async {
    await waitFor(finder, step: step);
    await tester.ensureVisible(finder.first);
    await tester.pump(_step);
    await tester.enterText(finder.first, text);
    await tester.pump(_step);
    final field = tester.widgetList<EditableText>(
      find.descendant(of: finder.first, matching: find.byType(EditableText)),
    );
    if (field.isNotEmpty && field.first.controller.text != text) {
      _fail(step, 'the text did not stay in the field');
    }
  }

  /// From a fresh install: past the guide and the intro to the sign-in form.
  Future<void> reachSignIn(AppLocalizations t) async {
    final skip = find.text(t.quickStartSkip);
    final introSignIn = find.text(t.authIntroSignIn);
    final emailField = find.byKey(const ValueKey(AppTestKeys.loginEmailField));
    while (true) {
      final seen = await waitForAny([
        emailField,
        introSignIn,
        skip,
      ], step: 'app start');
      if (seen == 0) return;
      await tap(seen == 1 ? introSignIn : skip, step: 'past the intro');
    }
  }

  /// From a fresh install: past the guide and the intro to the signed-in shell.
  Future<void> signIn(
    AppLocalizations t, {
    required String email,
    required String password,
  }) async {
    final skip = find.text(t.quickStartSkip);
    final introSignIn = find.text(t.authIntroSignIn);
    final emailField = find.byKey(const ValueKey(AppTestKeys.loginEmailField));
    final shell = find.byKey(
      const ValueKey(AppTestKeys.shellNotificationsButton),
    );
    while (true) {
      final seen = await waitForAny([
        shell,
        emailField,
        introSignIn,
        skip,
      ], step: 'app start');
      if (seen == 0) return;
      if (seen == 1) break;
      await tap(seen == 2 ? introSignIn : skip, step: 'past the intro');
    }
    // The sign-in sheet slides in; typing during the animation can be lost.
    for (var i = 0; i < 6; i++) {
      await tester.pump(_step);
    }
    await enterText(emailField, email, step: 'email');
    await enterText(
      find.byKey(const ValueKey(AppTestKeys.loginPasswordField)),
      password,
      step: 'password',
    );
    await tap(
      find.byKey(const ValueKey(AppTestKeys.authSubmitButton)),
      step: 'sign in',
    );
    await waitFor(
      shell,
      step: 'signed in',
      timeout: const Duration(seconds: 60),
    );
  }

  /// Text shown on screen, not text typed into a field (find.text matches both).
  Finder shownText(String text) => find.byWidgetPredicate(
    (widget) =>
        (widget is Text && widget.data == text) ||
        (widget is RichText && widget.text.toPlainText() == text),
  );

  /// Start and end date: each opens the date picker, OK keeps today.
  Future<void> pickTripDates() async {
    for (final key in ['trip-date-from', 'trip-date-to']) {
      final field = find.byKey(ValueKey(key));
      await waitFor(field, step: key);
      await tester.ensureVisible(field.first);
      await tester.pump(_step);
      await tap(field, step: key);
      await tap(find.text('OK'), step: '$key OK');
    }
  }

  /// Home: the empty state's "Create trip" button, else the + with that tooltip.
  Future<void> openCreateTrip(AppLocalizations t) async {
    final button = find.text(t.createTripAction).hitTestable();
    final plus = find.byTooltip(t.createTripAction).hitTestable();
    final seen = await waitForAny([button, plus], step: 'Create trip');
    await tap(seen == 0 ? button : plus, step: 'Create trip');
  }

  /// The category is required; [label] is its name in the picker.
  Future<void> pickExpenseCategory(String label) async {
    final button = find.byKey(const ValueKey('expense-category'));
    await waitFor(button, step: 'category button');
    await tester.ensureVisible(button.first);
    await tester.pump(_step);
    await tap(button, step: 'category button');
    await tap(
      find.descendant(
        of: find.byKey(const ValueKey('expense-category-picker')),
        matching: find.text(label),
      ),
      step: 'category $label',
    );
  }

  /// Some versions ask whether the trip is solo or with friends first.
  Future<void> chooseGroupTripIfAsked(AppLocalizations t) async {
    final name = find.byKey(const ValueKey('trip-form-name'));
    await waitFor(name, step: 'trip form');
  }

  /// Inside a trip: the empty list's "Add expenses", else the raised + button.
  Future<void> openAddExpense(AppLocalizations t) async {
    final empty = find.text(t.addExpensesAction);
    final plus = find.byKey(const ValueKey('nav-expenses-raised-icon'));
    final seen = await waitForAny([
      empty.hitTestable(),
      plus.hitTestable(),
    ], step: 'add expense button');
    await tap(seen == 0 ? empty : plus, step: 'open the expense form');
    await waitFor(
      find.byKey(const ValueKey('expense-form-amount')),
      step: 'expense form',
    );
  }
}
