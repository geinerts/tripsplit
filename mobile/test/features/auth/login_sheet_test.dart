import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tripsplit/app/router/app_router.dart';
import 'package:tripsplit/app/theme/app_design.dart';
import 'package:tripsplit/app/theme/app_theme.dart';
import 'package:tripsplit/core/errors/api_exception.dart';
import 'package:tripsplit/core/ui/test_keys.dart';
import 'package:tripsplit/features/auth/domain/entities/auth_user.dart';
import 'package:tripsplit/features/auth/presentation/controllers/auth_controller.dart';
import 'package:tripsplit/features/auth/presentation/pages/auth_intro_page.dart';
import 'package:tripsplit/l10n/app_localizations.dart';

const _user = AuthUser(id: 1, nickname: 'Anna', needsCredentials: false);

class _Auth implements AuthController {
  Future<AuthUser> Function()? onLogin;
  Future<AuthUser> Function()? onRegister;
  final logins = <String>[];
  final registrations = <List<String>>[];

  @override
  Future<AuthUser> loadCurrentUser() =>
      Future.error(const ApiException('Unauthorized', statusCode: 401));

  @override
  Future<AuthUser> login({required String email, required String password}) {
    logins.add(password);
    return onLogin?.call() ?? Future.value(_user);
  }

  @override
  Future<AuthUser> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) {
    registrations.add([firstName, lastName]);
    return onRegister?.call() ?? Future.value(_user);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final _email = find.byKey(const ValueKey(AppTestKeys.loginEmailField));
final _password = find.byKey(const ValueKey(AppTestKeys.loginPasswordField));
final _repeat = find.byKey(const ValueKey('auth-repeat-password-field'));
final _submit = find.byKey(const ValueKey(AppTestKeys.authSubmitButton));

Future<void> _openSheet(
  WidgetTester tester,
  _Auth auth, {
  bool signUp = false,
}) async {
  tester.view.physicalSize = const Size(402, 874);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.dark(),
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: AuthIntroPage(controller: auth),
      onGenerateRoute: (settings) => MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => Text('route ${settings.name}'),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text(signUp ? 'Sign up with email' : 'Sign in'));
  await tester.pumpAndSettle();
}

TextField _field(WidgetTester tester, Finder field) => tester.widget<TextField>(
  find.descendant(of: field, matching: find.byType(TextField)),
);

void main() {
  testWidgets('sign-in fields are labelled and offer saved passwords', (
    tester,
  ) async {
    await _openSheet(tester, _Auth());
    expect(find.text('Email address'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(
      _field(tester, _email).autofillHints,
      contains(AutofillHints.username),
    );
    expect(_field(tester, _password).autofillHints, [AutofillHints.password]);
    expect(find.byType(AutofillGroup), findsOneWidget);
    expect(find.byTooltip('Show password'), findsOneWidget);

    // Dark text on the light green button, as drawn.
    final label = tester.renderObject<RenderParagraph>(
      find.descendant(of: _submit, matching: find.byType(RichText)),
    );
    expect(label.text.style?.color, AppDesign.authOnButton);
  });

  testWidgets('signing in accepts any password the server may know', (
    tester,
  ) async {
    final auth = _Auth();
    await _openSheet(tester, auth);
    await tester.enterText(_email, 'anna@example.com');
    await tester.tap(_submit);
    await tester.pump();
    expect(find.text('Enter your password.'), findsOneWidget);

    await tester.enterText(_password, 'short');
    await tester.pump();
    // Re-checked as it is typed, after the first try.
    expect(find.text('Enter your password.'), findsNothing);
    await tester.tap(_submit);
    await tester.pumpAndSettle();
    expect(auth.logins, ['short']);
    expect(find.text('route ${AppRouter.trips}'), findsOneWidget);
  });

  testWidgets('server and network errors are shown in the app language', (
    tester,
  ) async {
    final auth = _Auth();
    await _openSheet(tester, auth);
    await tester.enterText(_email, 'anna@example.com');
    await tester.enterText(_password, 'Secret1!');

    auth.onLogin = () => Future.error(
      const ApiException('Invalid email or password.', statusCode: 401),
    );
    await tester.tap(_submit);
    await tester.pumpAndSettle();
    expect(find.text('Wrong email or password.'), findsOneWidget);

    auth.onLogin = () => Future.error(
      const ApiException(
        'Too many requests. Try again later.',
        statusCode: 429,
      ),
    );
    await tester.tap(_submit);
    await tester.pumpAndSettle();
    expect(
      find.text('Too many attempts. Wait a few minutes and try again.'),
      findsOneWidget,
    );

    auth.onLogin = () => Future.error(
      const ApiException('Network unavailable.', isNetworkError: true),
    );
    await tester.tap(_submit);
    await tester.pumpAndSettle();
    expect(
      find.text('No internet connection. Check your connection and try again.'),
      findsOneWidget,
    );
    final error = tester.getSemantics(
      find.byKey(const ValueKey('auth-error-text')),
    );
    expect(error.flagsCollection.isLiveRegion, isTrue);
  });

  testWidgets('the sheet switches to sign-up without showing errors', (
    tester,
  ) async {
    await _openSheet(tester, _Auth());
    await tester.tap(_submit);
    await tester.pump();
    expect(find.text('Email is required.'), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, 'Sign up'));
    await tester.pumpAndSettle();
    expect(find.text('Full name'), findsOneWidget);
    expect(find.text('Repeat password'), findsOneWidget);
    expect(find.text('Email is required.'), findsNothing);
    expect(
      find.text(
        'At least 8 characters, with an uppercase letter, a number and a symbol.',
      ),
      findsOneWidget,
    );
    expect(_field(tester, _password).autofillHints, [
      AutofillHints.newPassword,
    ]);
    expect(_field(tester, _repeat).autofillHints, [AutofillHints.newPassword]);
  });

  testWidgets('sign-up checks the name like the server does', (tester) async {
    final auth = _Auth();
    await _openSheet(tester, auth, signUp: true);
    final name = find.byType(TextFormField).first;
    expect(_field(tester, name).autofillHints, [AutofillHints.name]);
    expect(_field(tester, name).textCapitalization, TextCapitalization.words);

    await tester.enterText(name, 'J. Smith');
    await tester.enterText(_email, 'anna@example.com');
    await tester.enterText(_password, 'Secret1!');
    await tester.enterText(_repeat, 'Secret2!');
    await tester.tap(_submit);
    await tester.pump();
    expect(
      find.text(
        'Use only letters, spaces, hyphens and apostrophes in your name.',
      ),
      findsOneWidget,
    );
    expect(find.text('Passwords do not match.'), findsOneWidget);

    // A curly apostrophe from a phone keyboard becomes the straight one.
    await tester.enterText(name, 'Mar’yana O’Neil');
    await tester.enterText(_repeat, 'Secret1!');
    await tester.tap(_submit);
    await tester.pumpAndSettle();
    expect(auth.registrations, [
      ["Mar'yana", "O'Neil"],
    ]);
  });

  testWidgets('a tap above the sheet closes it', (tester) async {
    await _openSheet(tester, _Auth());
    expect(_email, findsOneWidget);
    await tester.tapAt(const Offset(200, 120));
    await tester.pumpAndSettle();
    expect(_email, findsNothing);
  });

  testWidgets('signing in still finishes if the sheet was closed meanwhile', (
    tester,
  ) async {
    final auth = _Auth();
    final reply = Completer<AuthUser>();
    auth.onLogin = () => reply.future;
    await _openSheet(tester, auth);
    await tester.enterText(_email, 'anna@example.com');
    await tester.enterText(_password, 'Secret1!');
    await tester.tap(_submit);
    await tester.pump();

    // While waiting, a tap above the sheet does nothing. The spinner never
    // settles, so time is pumped by hand.
    await tester.tapAt(const Offset(200, 120));
    await tester.pump(const Duration(seconds: 1));
    expect(_email, findsOneWidget);

    // A pop is refused while waiting (back gesture, drag); the sheet can only
    // go away if something removes it outright.
    final sheet = tester.element(_email);
    Navigator.of(sheet).maybePop();
    await tester.pump(const Duration(seconds: 1));
    expect(_email, findsOneWidget);
    Navigator.of(sheet).removeRoute(ModalRoute.of(sheet)!);
    await tester.pump(const Duration(seconds: 1));
    expect(_email, findsNothing);

    reply.complete(_user);
    await tester.pumpAndSettle();
    expect(find.text('route ${AppRouter.trips}'), findsOneWidget);
  });

  testWidgets('green buttons keep dark text and spinner in every state', (
    tester,
  ) async {
    final auth = _Auth();
    final reply = Completer<AuthUser>();
    auth.onLogin = () => reply.future;
    await _openSheet(tester, auth);
    // The welcome screen's button, under the sheet.
    final email = tester.renderObject<RenderParagraph>(
      find.text('Sign up with email'),
    );
    expect(email.text.style?.color, AppDesign.authOnButton);

    await tester.enterText(_email, 'anna@example.com');
    await tester.enterText(_password, 'Secret1!');
    await tester.tap(_submit);
    await tester.pump();
    final spinner = tester.widget<CircularProgressIndicator>(
      find.descendant(
        of: _submit,
        matching: find.byType(CircularProgressIndicator),
      ),
    );
    expect(spinner.color, AppDesign.authOnButton);
    reply.complete(_user);
    await tester.pumpAndSettle();
  });

  testWidgets('the welcome screen names the terms and privacy policy', (
    tester,
  ) async {
    await _openSheet(tester, _Auth());
    await tester.tapAt(const Offset(200, 120));
    await tester.pumpAndSettle();
    final notice = find.byKey(const ValueKey('auth-legal-notice'));
    expect(notice, findsOneWidget);
    final text = tester.widget<Text>(notice).textSpan!.toPlainText();
    expect(
      text,
      'By continuing, you agree to the Terms of Use. '
      'Our Privacy Policy explains how we handle your data.',
    );
  });
}
