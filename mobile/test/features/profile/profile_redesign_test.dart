import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tripsplit/app/theme/app_theme.dart';
import 'package:tripsplit/app/theme/theme_mode_controller.dart';
import 'package:tripsplit/app/theme/theme_mode_scope.dart';
import 'package:tripsplit/app/locale/app_locale_controller.dart';
import 'package:tripsplit/app/locale/app_locale_scope.dart';
import 'package:tripsplit/core/errors/api_exception.dart';
import 'package:tripsplit/core/ui/app_settings_widgets.dart';
import 'package:tripsplit/features/auth/data/models/auth_user_model.dart';
import 'package:tripsplit/features/auth/domain/entities/auth_user.dart';
import 'package:tripsplit/features/auth/domain/entities/notification_preferences.dart';
import 'package:tripsplit/features/auth/presentation/controllers/auth_controller.dart';
import 'package:tripsplit/features/auth/presentation/pages/profile_page.dart';
import 'package:tripsplit/features/auth/presentation/widgets/profile_avatar_button.dart';
import 'package:tripsplit/l10n/app_localizations.dart';
import 'package:tripsplit/core/ui/splyto_illustration.dart';

class _Auth implements AuthController {
  AuthUser user = AuthUserModel.fromLegacyMap({
    'id': 1,
    'nickname': 'Matiss',
    'first_name': 'Matiss',
    'last_name': 'Geinerts',
    'email': 'matiss@example.com',
    'has_password': true,
    'preferred_currency_code': 'EUR',
    'premium_access': {
      'schema_version': 1,
      'account_id': 1,
      'plan': 'free',
      'source': null,
      'expires_at': null,
      'checked_at': '2026-10-22T12:00:00Z',
      'refresh_after_seconds': 300,
      'billing_enabled': false,
      'limits_enforced': false,
    },
  });
  NotificationPreferences prefs = const NotificationPreferences.defaults();
  Object? error;
  Completer<NotificationPreferences>? pending;
  final updates = <Map<Symbol, dynamic>>[];
  final profiles = <Map<Symbol, dynamic>>[];
  int logoutCalls = 0;
  final passwordEmails = <String>[];
  final verificationEmails = <String>[];
  @override
  Future<void> requestEmailVerificationLink({required String email}) async {
    verificationEmails.add(email);
  }

  @override
  Future<void> requestPasswordReset({required String email}) async {
    passwordEmails.add(email);
    if (error != null) throw error!;
  }

  @override
  AuthUser? get currentUser => user;
  @override
  Future<AuthUser> loadCurrentUser() async => user;
  @override
  NotificationPreferences get notificationPreferences => prefs;
  @override
  Future<NotificationPreferences> loadNotificationPreferences() async => prefs;
  Uint8List? avatarBytes;
  Completer<AuthUser>? removeAvatarPending;
  int removeAvatarCalls = 0;
  @override
  Uint8List? avatarBytesFor(AuthUser? user) => avatarBytes;
  @override
  Future<AuthUser?> removeAvatar() {
    removeAvatarCalls++;
    return removeAvatarPending?.future ?? Future.value(user);
  }

  @override
  String? avatarUrlFor(AuthUser? user, {bool preferThumb = false}) => null;
  @override
  dynamic noSuchMethod(Invocation i) {
    if (i.memberName == #updateNotificationPreferences) {
      updates.add(i.namedArguments);
      if (error != null) return Future<NotificationPreferences>.error(error!);
      if (pending != null) return pending!.future;
      prefs = prefs.copyWith(
        pushExpenseAddedEnabled: i.namedArguments[#pushExpenseAddedEnabled],
        pushFriendInvitesEnabled: i.namedArguments[#pushFriendInvitesEnabled],
        pushTripUpdatesEnabled: i.namedArguments[#pushTripUpdatesEnabled],
        pushSettlementUpdatesEnabled:
            i.namedArguments[#pushSettlementUpdatesEnabled],
        pushCommentsEnabled: i.namedArguments[#pushCommentsEnabled],
        pushTripInvitesEnabled: i.namedArguments[#pushTripInvitesEnabled],
        pushTripStatusEnabled: i.namedArguments[#pushTripStatusEnabled],
        pushPaymentRequestsEnabled:
            i.namedArguments[#pushPaymentRequestsEnabled],
        pushPaymentsEnabled: i.namedArguments[#pushPaymentsEnabled],
        pushRemindersEnabled: i.namedArguments[#pushRemindersEnabled],
        pushLocationEnabled: i.namedArguments[#pushLocationEnabled],
        inAppBannerEnabled: i.namedArguments[#inAppBannerEnabled],
        inAppExpenseAddedEnabled: i.namedArguments[#inAppExpenseAddedEnabled],
        emailTripReportEnabled: i.namedArguments[#emailTripReportEnabled],
      );
      return Future.value(prefs);
    }
    if (i.memberName == #updateProfile) {
      profiles.add(i.namedArguments);
      if (error != null) return Future<AuthUser>.error(error!);
      return Future.value(user);
    }
    if (i.memberName == #logout) {
      logoutCalls++;
      return Future.value(true);
    }
    return super.noSuchMethod(i);
  }
}

Future<void> _mount(
  WidgetTester tester,
  _Auth auth, {
  bool dark = false,
  String locale = 'en',
  double scale = 1,
  double width = 390,
  GlobalKey? boundary,
  ProfilePageCommandController? commands,
  VoidCallback? onQuickStart,
}) async {
  SharedPreferences.setMockInitialValues({});
  tester.view.physicalSize = Size(width, 844);
  tester.view.devicePixelRatio = 1;
  tester.view.padding = const FakeViewPadding(top: 44, bottom: 20);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPadding);
  final theme = ThemeModeController();
  final language = AppLocaleController();
  await theme.setThemeMode(dark ? ThemeMode.dark : ThemeMode.light);
  await language.setMode(
    AppLocaleMode.values.firstWhere((mode) => mode.languageCode == locale),
  );
  addTearDown(theme.dispose);
  addTearDown(language.dispose);
  await tester.pumpWidget(
    RepaintBoundary(
      key: boundary,
      child: AnimatedBuilder(
        animation: Listenable.merge([theme, language]),
        builder: (context, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: theme.themeMode,
          locale: language.locale ?? Locale(locale),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          builder: (context, child) => ThemeModeScope(
            controller: theme,
            child: AppLocaleScope(
              controller: language,
              child: MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: TextScaler.linear(scale)),
                child: child!,
              ),
            ),
          ),
          home: ProfilePage(
            controller: auth,
            commandController: commands,
            onQuickStartRequested: onQuickStart ?? () {},
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

AppLocalizations _t(WidgetTester tester) => AppLocalizations.of(
  tester.element(find.byType(ProfilePage, skipOffstage: false)),
)!;
Future<void> _tap(WidgetTester tester, String text) async {
  final target = find.text(text);
  if (target.evaluate().isEmpty) {
    tester
        .state<ScrollableState>(find.byType(Scrollable).last)
        .position
        .jumpTo(0);
    await tester.pumpAndSettle();
  }
  for (var i = 0; i < 30 && target.evaluate().isEmpty; i++) {
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -180));
    await tester.pumpAndSettle();
  }
  expect(target, findsWidgets, reason: 'Missing settings action: $text');
  await tester.ensureVisible(target.first);
  await tester.pumpAndSettle();
  await tester.tap(target.first);
  await tester.pumpAndSettle();
}

Future<void> _back(WidgetTester tester) async {
  tester.state<NavigatorState>(find.byType(Navigator).last).pop();
  await tester.pumpAndSettle();
}

Future<void> _capture(WidgetTester tester, GlobalKey key, String name) async {
  expect(tester.takeException(), isNull);
  await tester.runAsync(() async {
    final image =
        await (key.currentContext!.findRenderObject() as RenderRepaintBoundary)
            .toImage();
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File('../output/design/profile/$name.png');
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes!.buffer.asUint8List());
    image.dispose();
  });
}

// A 1×1 PNG, so the profile has a photo that can be removed.
const _pngPixel =
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==';

Finder _avatarSpinner() => find.descendant(
  of: find.byType(ProfileAvatarButton),
  matching: find.byType(CircularProgressIndicator),
);

/// Opens the photo menu and picks "Remove", leaving the request open.
Future<void> _startAvatarRemoval(WidgetTester tester, _Auth auth) async {
  final t = _t(tester);
  await tester.tap(find.byType(ProfileAvatarButton));
  await tester.pumpAndSettle();
  await tester.tap(find.text(t.removeAvatarAction));
  // The spinner never settles, so pump past the sheet's closing animation.
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}

void main() {
  setUpAll(() async {
    WidgetController.hitTestWarningShouldBeFatal = true;
    await (FontLoader(
      'Inter',
    )..addFont(rootBundle.load('assets/fonts/Inter.ttf'))).load();
    await (FontLoader(
      'MaterialIcons',
    )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
  });
  for (final dark in [false, true]) {
    for (final locale in AppLocalizations.supportedLocales.map(
      (locale) => locale.languageCode,
    )) {
      testWidgets('profile settings 320px 200% $locale dark=$dark', (
        tester,
      ) async {
        final commands = ProfilePageCommandController();
        await _mount(
          tester,
          _Auth(),
          dark: dark,
          locale: locale,
          width: 320,
          scale: 2,
          commands: commands,
        );
        final t = _t(tester);
        for (final label in [t.profileAppearance, t.profileLanguage]) {
          await _tap(tester, label);
          expect(tester.takeException(), isNull);
          await _back(tester);
        }
        await _tap(tester, t.notificationsTitle);
        for (final label in [
          t.profileAppBanners,
          t.profilePushNotificationsTitle,
        ]) {
          await _tap(tester, label);
          expect(tester.takeException(), isNull);
          await _back(tester);
        }
        expect(tester.takeException(), isNull);
        await _back(tester);
        await _tap(tester, 'Matiss Geinerts');
        await _tap(tester, t.profileEditPaymentMethod);
        expect(tester.takeException(), isNull);
        await _back(tester);
        commands.requestCloseEditMode();
        await tester.pumpAndSettle();
        await _tap(tester, t.profileAccountAndSecurity);
        for (final label in [t.profileChangePassword, t.accountDeleteTitle]) {
          await _tap(tester, label);
          expect(tester.takeException(), isNull);
          await _back(tester);
        }
        expect(tester.takeException(), isNull);
        await _back(tester);
        await _tap(tester, t.profileHelpTitle);
        for (final label in [t.quickStartTitle, t.profileRateSplyto]) {
          expect(find.text(label), findsOneWidget);
        }
        await _tap(tester, t.profileContactUs);
        expect(tester.takeException(), isNull);
        await _back(tester);
        await _back(tester);
        expect(find.text(t.profilePrivacyPolicy), findsNothing);
        expect(find.byType(ProfilePage), findsOneWidget);
      });
    }
  }
  testWidgets(
    'avatar shows a spinner and ignores taps while the photo request runs',
    (tester) async {
      final pending = Completer<AuthUser>();
      final auth = _Auth()
        ..avatarBytes = base64Decode(_pngPixel)
        ..removeAvatarPending = pending;
      await _mount(tester, auth);
      final t = _t(tester);
      expect(_avatarSpinner(), findsNothing);
      expect(find.bySemanticsLabel(t.profileChangePhoto), findsOneWidget);

      await _startAvatarRemoval(tester, auth);
      expect(auth.removeAvatarCalls, 1);
      expect(_avatarSpinner(), findsOneWidget);
      expect(find.bySemanticsLabel(t.profileUploadingPhoto), findsOneWidget);

      // A tap during the request opens neither the photo menu nor the edit page.
      await tester.tap(find.byType(ProfileAvatarButton));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text(t.takePhotoAction), findsNothing);
      expect(find.text(t.profileEditPaymentMethod), findsNothing);
      expect(auth.removeAvatarCalls, 1);
      expect(_avatarSpinner(), findsOneWidget);

      auth.avatarBytes = null;
      pending.complete(auth.user);
      await tester.pumpAndSettle();
      expect(_avatarSpinner(), findsNothing);
      expect(find.text(t.avatarRemovedMessage), findsOneWidget);
      // Without a photo the initials join the label.
      expect(
        find.bySemanticsLabel(
          RegExp('^${RegExp.escape(t.profileChangePhoto)}'),
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'avatar spinner goes away and the error shows when the request fails',
    (tester) async {
      final pending = Completer<AuthUser>();
      final auth = _Auth()
        ..avatarBytes = base64Decode(_pngPixel)
        ..removeAvatarPending = pending;
      await _mount(tester, auth);
      final t = _t(tester);

      await _startAvatarRemoval(tester, auth);
      expect(_avatarSpinner(), findsOneWidget);

      pending.completeError(const ApiException('Photo server unavailable'));
      await tester.pumpAndSettle();
      expect(_avatarSpinner(), findsNothing);
      expect(find.text('Photo server unavailable'), findsOneWidget);
      expect(find.text(t.avatarRemovedMessage), findsNothing);

      // The avatar accepts taps again.
      await tester.tap(find.byType(ProfileAvatarButton));
      await tester.pumpAndSettle();
      expect(find.text(t.takePhotoAction), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets('main level keeps rare and dangerous actions one level deeper', (
    tester,
  ) async {
    await _mount(tester, _Auth());
    final t = _t(tester);
    for (final label in [
      t.profileAppearance,
      t.profileLanguage,
      t.notificationsTitle,
      t.profileAccountAndSecurity,
      t.profileHelpTitle,
      t.profileAppSettingsSectionTitle,
      t.profileAccountSectionTitle,
    ]) {
      expect(find.text(label), findsOneWidget, reason: label);
    }
    expect(find.text(t.logOutButton), findsNothing);
    expect(find.byKey(const ValueKey('profile-app-version')), findsNothing);
    for (final label in [
      t.accountDeleteTitle,
      t.profileChangePassword,
      t.profileContactUs,
      t.quickStartTitle,
      t.profileRateSplyto,
      t.profileAppBanners,
      t.profilePushNotificationsTitle,
    ]) {
      expect(find.text(label), findsNothing, reason: label);
    }
    expect(find.byType(Switch), findsNothing);
  });

  for (final (verified, shown, hidden) in [
    (true, 'profile-email-verified', 'profile-email-not-verified'),
    (false, 'profile-email-not-verified', 'profile-email-verified'),
    (null, null, 'profile-email-verified'),
  ]) {
    testWidgets('email status when verified is $verified', (tester) async {
      final auth = _Auth()
        ..user = _Auth().user.copyWith(emailVerified: verified);
      await _mount(tester, auth);
      if (shown != null) {
        expect(find.byKey(ValueKey(shown)), findsOneWidget);
      }
      expect(find.byKey(ValueKey(hidden)), findsNothing);
      if (verified == null) {
        expect(
          find.byKey(const ValueKey('profile-email-not-verified')),
          findsNothing,
        );
      }
    });
  }

  testWidgets('an unverified email can send its link from the profile', (
    tester,
  ) async {
    final auth = _Auth()..user = _Auth().user.copyWith(emailVerified: false);
    await _mount(tester, auth);
    final t = _t(tester);
    await tester.tap(find.byKey(const ValueKey('profile-email-not-verified')));
    await tester.pumpAndSettle();
    expect(auth.verificationEmails, ['matiss@example.com']);
    expect(find.text(t.profileEmailVerificationSent), findsOneWidget);
  });

  test('email status comes from the server and is kept per account', () {
    final user = AuthUserModel.fromLegacyMap({
      'id': 1,
      'nickname': 'A',
      'email_verified': true,
    });
    expect(user.emailVerified, isTrue);
    expect(user.copyWith(nickname: 'B').emailVerified, isTrue);
    expect(user.copyWith(id: 2).emailVerified, isNull);
    expect(
      AuthUserModel.fromLegacyMap({'id': 1, 'nickname': 'A'}).emailVerified,
      isNull,
    );
  });

  testWidgets('delete account stays separated below the password action', (
    tester,
  ) async {
    await _mount(tester, _Auth());
    final t = _t(tester);
    await _tap(tester, t.profileAccountAndSecurity);
    final password = tester.getBottomLeft(find.text(t.profileChangePassword));
    final delete = tester.getTopLeft(find.text(t.accountDeleteTitle));
    expect(delete.dy - password.dy, greaterThan(200));
    await _tap(tester, t.accountDeleteTitle);
    expect(find.byKey(const ValueKey('account-delete-submit')), findsOneWidget);
  });

  testWidgets('help rows open the guide, contact sheet and rating hint', (
    tester,
  ) async {
    var quickStarts = 0;
    await _mount(tester, _Auth(), onQuickStart: () => quickStarts++);
    final t = _t(tester);
    await _tap(tester, t.profileHelpTitle);
    await _tap(tester, t.quickStartTitle);
    expect(quickStarts, 1);
    await _tap(tester, t.profileRateSplyto);
    expect(
      find.text(t.profileStoreRatingActionWillConnectedNextStep),
      findsOneWidget,
    );
    await _tap(tester, t.profileContactUs);
    expect(find.text(t.profileContactDescription), findsOneWidget);
  });

  testWidgets('master push switch saves all, rolls back on failure', (
    tester,
  ) async {
    final auth = _Auth();
    await _mount(tester, auth);
    final t = _t(tester);
    await _tap(tester, t.notificationsTitle);
    expect(auth.updates, isEmpty);
    final push = find.byType(Switch).at(1);
    expect(tester.widget<Switch>(push).value, true);
    auth.error = const ApiException('Save failed');
    await tester.tap(push);
    await tester.pumpAndSettle();
    expect(auth.updates.single[#pushTripUpdatesEnabled], false);
    expect(tester.widget<Switch>(push).value, true);
    expect(find.text('Save failed'), findsOneWidget);
    auth.error = null;
    await tester.tap(push);
    await tester.pumpAndSettle();
    expect(auth.updates.last[#pushExpenseAddedEnabled], false);
    expect(auth.updates.last[#pushFriendInvitesEnabled], false);
    expect(auth.updates.last[#pushSettlementUpdatesEnabled], false);
    expect(auth.updates.last[#pushCommentsEnabled], false);
    expect(auth.updates.last[#pushRemindersEnabled], false);
    expect(auth.updates.last[#pushLocationEnabled], false);
    expect(auth.updates.last[#inAppBannerEnabled], isNull);
    expect(tester.widget<Switch>(push).value, false);
    expect(auth.prefs.pushTripUpdatesEnabled, false);
  });

  testWidgets('push page has one switch per category, each saved alone', (
    tester,
  ) async {
    final auth = _Auth();
    await _mount(tester, auth);
    final t = _t(tester);
    await _tap(tester, t.notificationsTitle);
    await _tap(tester, t.profilePushNotificationsTitle);
    for (final label in [
      t.profileExpenseUpdates,
      t.profilePushCommentsTitle,
      t.profilePushTripInvitesTitle,
      t.profilePushTripStatusTitle,
      t.profilePushPaymentRequestsTitle,
      t.profilePushPaymentsTitle,
      t.profilePushRemindersTitle,
      t.profilePushLocationTitle,
      t.profileFriendInvites,
    ]) {
      await tester.scrollUntilVisible(
        find.text(label),
        100,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text(label), findsOneWidget, reason: label);
    }
    final reminders = find.descendant(
      of: find.widgetWithText(AppSettingsRow, t.profilePushRemindersTitle),
      matching: find.byType(Switch),
    );
    await tester.tap(reminders);
    await tester.pumpAndSettle();
    final sent = Map.fromEntries(
      auth.updates.single.entries.where((entry) => entry.value != null),
    );
    expect(sent.keys, [#pushRemindersEnabled]);
    expect(auth.updates.single[#pushRemindersEnabled], false);
    expect(tester.widget<Switch>(reminders).value, false);
    expect(auth.prefs.pushPaymentsEnabled, true);
  });

  testWidgets('trip report email switch saves only its own setting', (
    tester,
  ) async {
    final auth = _Auth();
    await _mount(tester, auth);
    final t = _t(tester);
    await _tap(tester, t.notificationsTitle);
    final toggle = find.byKey(const ValueKey('email-trip-report-switch'));
    expect(tester.widget<Switch>(toggle).value, true);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(auth.updates.single[#emailTripReportEnabled], false);
    expect(auth.updates.single[#pushTripUpdatesEnabled], isNull);
    expect(tester.widget<Switch>(toggle).value, false);
  });

  testWidgets('master in-app switch turns off banners and every in-app type', (
    tester,
  ) async {
    final auth = _Auth();
    await _mount(tester, auth);
    await _tap(tester, _t(tester).notificationsTitle);
    final inApp = find.byType(Switch).first;
    await tester.tap(inApp);
    await tester.pumpAndSettle();
    final update = auth.updates.single;
    expect(update[#inAppBannerEnabled], false);
    expect(update[#inAppTripFinishedEnabled], false);
    expect(update[#inAppSettlementConfirmedEnabled], false);
    expect(update[#pushTripUpdatesEnabled], isNull);
    expect(tester.widget<Switch>(inApp).value, false);
  });

  testWidgets('master switch shows changes made on the detail page', (
    tester,
  ) async {
    final auth = _Auth();
    await _mount(tester, auth);
    final t = _t(tester);
    await _tap(tester, t.notificationsTitle);
    await _tap(tester, t.profilePushNotificationsTitle);
    for (final label in [
      t.profileExpenseUpdates,
      t.profilePushCommentsTitle,
      t.profilePushTripInvitesTitle,
      t.profilePushTripStatusTitle,
      t.profilePushPaymentRequestsTitle,
      t.profilePushPaymentsTitle,
      t.profilePushRemindersTitle,
      t.profilePushLocationTitle,
      t.profileFriendInvites,
    ]) {
      await tester.scrollUntilVisible(
        find.text(label),
        100,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(
        find.descendant(
          of: find.widgetWithText(AppSettingsRow, label),
          matching: find.byType(Switch),
        ),
      );
      await tester.pumpAndSettle();
    }
    expect(auth.updates.length, 9);
    await _back(tester);
    expect(find.text(t.profilePushNotificationsTitle), findsOneWidget);
    expect(tester.widget<Switch>(find.byType(Switch).at(1)).value, false);
  });

  testWidgets(
    'push row opens details without toggling; failed save rolls back',
    (tester) async {
      final auth = _Auth();
      await _mount(tester, auth);
      await _tap(tester, _t(tester).notificationsTitle);
      await _tap(tester, _t(tester).profilePushNotificationsTitle);
      expect(auth.updates, isEmpty);
      auth.error = const ApiException('Save failed');
      await tester.tap(find.byType(Switch).first);
      await tester.pumpAndSettle();
      expect(auth.updates.single[#pushExpenseAddedEnabled], false);
      expect(tester.widget<Switch>(find.byType(Switch).first).value, true);
      expect(find.text('Save failed'), findsOneWidget);
    },
  );
  testWidgets('notification save blocks duplicate changes and keeps result', (
    tester,
  ) async {
    final auth = _Auth()..pending = Completer<NotificationPreferences>();
    await _mount(tester, auth);
    await _tap(tester, _t(tester).notificationsTitle);
    await _tap(tester, _t(tester).profileAppBanners);
    await tester.tap(find.byType(Switch).first);
    await tester.pump();
    expect(tester.widget<Switch>(find.byType(Switch).first).onChanged, isNull);
    expect(auth.updates.length, 1);
    auth.pending!.complete(
      auth.prefs.copyWith(inAppExpenseAddedEnabled: false),
    );
    await tester.pumpAndSettle();
    expect(tester.widget<Switch>(find.byType(Switch).first).value, false);
  });
  for (final status in <bool?>[false, null]) {
    testWidgets('password setup for status $status uses email proof', (
      tester,
    ) async {
      final auth = _Auth();
      auth.user = auth.user.copyWith(
        hasPassword: status,
        clearPasswordStatus: status == null,
      );
      await _mount(tester, auth);
      final t = _t(tester);
      await _tap(tester, t.profileAccountAndSecurity);
      await _tap(
        tester,
        status == false ? t.profileSetPassword : t.profileManagePassword,
      );
      expect(find.byType(TextFormField), findsOneWidget);
      expect(
        tester.widget<TextFormField>(find.byType(TextFormField)).initialValue,
        'matiss@example.com',
      );
      expect(find.text('Current password'), findsNothing);
      await _tap(tester, t.authSendLink);
      expect(auth.passwordEmails, ['matiss@example.com']);
      expect(auth.profiles, isEmpty);
      expect(auth.logoutCalls, 0);
      expect(find.text(t.forgotPasswordSuccessMessage), findsOneWidget);
      expect(find.byType(SplytoEmailSentIllustration), findsOneWidget);
    });
  }

  testWidgets('password email failure can retry without changing credentials', (
    tester,
  ) async {
    final auth = _Auth()..error = const ApiException('Try later');
    auth.user = auth.user.copyWith(hasPassword: false);
    await _mount(tester, auth);
    final t = _t(tester);
    await _tap(tester, t.profileAccountAndSecurity);
    await _tap(tester, t.profileSetPassword);
    await _tap(tester, t.authSendLink);
    expect(find.text('Try later'), findsOneWidget);
    auth.error = null;
    await _tap(tester, t.authSendLink);
    expect(auth.passwordEmails.length, 2);
    expect(find.text(t.forgotPasswordSuccessMessage), findsOneWidget);
    expect(find.byType(SplytoEmailSentIllustration), findsOneWidget);
    expect(auth.profiles, isEmpty);
  });

  testWidgets('stale password setup cannot send after account switch', (
    tester,
  ) async {
    final auth = _Auth();
    auth.user = auth.user.copyWith(hasPassword: false);
    await _mount(tester, auth);
    final t = _t(tester);
    await _tap(tester, t.profileAccountAndSecurity);
    await _tap(tester, t.profileSetPassword);
    auth.user = auth.user.copyWith(id: 2);
    await _tap(tester, t.authSendLink);
    expect(auth.passwordEmails, isEmpty);
    expect(auth.user.hasPassword, isNull);
  });

  testWidgets('password validation preserves fields on API failure', (
    tester,
  ) async {
    final auth = _Auth()
      ..error = const ApiException('Incorrect current password');
    await _mount(tester, auth);
    final t = _t(tester);
    await _tap(tester, t.profileAccountAndSecurity);
    await _tap(tester, t.profileChangePassword);
    await _tap(tester, t.saveAction);
    expect(auth.profiles, isEmpty);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'old-secret');
    await tester.enterText(fields.at(1), 'new-secret');
    await tester.enterText(fields.at(2), 'new-secret');
    await _tap(tester, t.saveAction);
    expect(auth.profiles.single[#currentPassword], 'old-secret');
    expect(auth.profiles.single[#password], 'new-secret');
    expect(find.text('Incorrect current password'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(3));
    auth.error = null;
    await _tap(tester, t.saveAction);
    expect(auth.profiles.length, 2);
    expect(find.byType(TextFormField), findsNothing);
    expect(find.text(t.profileEditPasswordUpdated), findsOneWidget);
    expect(find.text(t.profileAccountAndSecurity), findsOneWidget);
  });
  testWidgets('logout cancellation and contact sheet without a feedback form', (
    tester,
  ) async {
    final auth = _Auth();
    await _mount(tester, auth);
    final t = _t(tester);
    await _tap(tester, t.profileAccountAndSecurity);
    await _tap(tester, t.logOutButton);
    await tester.tap(find.text(t.cancelAction));
    await tester.pumpAndSettle();
    expect(auth.logoutCalls, 0);
    await _back(tester);
    await _tap(tester, t.profileHelpTitle);
    expect(find.byKey(const ValueKey('profile-app-version')), findsOneWidget);
    await _tap(tester, t.profileContactUs);
    expect(find.text(t.profileContactDescription), findsOneWidget);
    expect(find.byType(TextFormField), findsNothing);
    expect(find.byType(SelectableText), findsOneWidget);
    await _back(tester);
  });
  testWidgets('theme and language selections update the actual app', (
    tester,
  ) async {
    await _mount(tester, _Auth());
    await _tap(tester, _t(tester).profileAppearance);
    await _tap(tester, _t(tester).themeModeDark);
    expect(
      Theme.of(tester.element(find.byType(ProfilePage))).brightness,
      Brightness.dark,
    );
    await _tap(tester, _t(tester).profileLanguage);
    await _tap(tester, 'Latviešu');
    expect(
      Localizations.localeOf(tester.element(find.byType(ProfilePage)))
          .languageCode,
      'lv',
    );
  });
  testWidgets(
    'payment sharing defaults off and only saves after confirmation',
    (tester) async {
      final auth = _Auth();
      await _mount(tester, auth);
      final t = _t(tester);
      await _tap(tester, 'Matiss Geinerts');
      await _tap(tester, t.profileEditPaymentMethod);
      final toggle = find.byKey(const ValueKey('profile-payment-sharing'));
      expect(tester.widget<SwitchListTile>(toggle).value, isFalse);
      await tester.tap(toggle);
      await tester.pumpAndSettle();
      expect(auth.profiles, isEmpty);
      await _back(tester);
      expect(auth.profiles, isEmpty);
      await _tap(tester, t.profileEditPaymentMethod);
      expect(tester.widget<SwitchListTile>(toggle).value, isFalse);
      await tester.tap(toggle);
      await tester.pumpAndSettle();
      await _tap(tester, t.profileEditSaveDetails);
      expect(auth.profiles.single[#sharePaymentDetailsWithTrips], isTrue);
    },
  );

  testWidgets('previous payment sharing consent can be switched off', (
    tester,
  ) async {
    final auth = _Auth();
    auth.user = auth.user.copyWith(sharePaymentDetailsWithTrips: true);
    await _mount(tester, auth);
    final t = _t(tester);
    await _tap(tester, 'Matiss Geinerts');
    await _tap(tester, t.profileEditPaymentMethod);
    final toggle = find.byKey(const ValueKey('profile-payment-sharing'));
    expect(tester.widget<SwitchListTile>(toggle).value, isTrue);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    await _tap(tester, t.profileEditSaveDetails);
    expect(auth.profiles.single[#sharePaymentDetailsWithTrips], isFalse);
  });

  testWidgets(
    'payment methods preserve edits while switching and cancel without saving',
    (tester) async {
      final auth = _Auth();
      await _mount(tester, auth);
      final t = _t(tester);
      await _tap(tester, 'Matiss Geinerts');
      await _tap(tester, t.profileEditPaymentMethod);
      await tester.enterText(
        find.byType(TextField).first,
        'LV80BANK0000435195001',
      );
      await _tap(tester, t.profileEditBankTransferIbanSwift);
      await _tap(tester, t.profileEditRevolut);
      await _tap(tester, t.profileEditRevolut);
      await _tap(tester, t.profileEditBankTransferIbanSwift);
      expect(find.text('LV80BANK0000435195001'), findsOneWidget);
      await _back(tester);
      expect(auth.profiles, isEmpty);
    },
  );
  testWidgets(
    'contact address can be copied on a narrow screen with large text',
    (tester) async {
      await _mount(tester, _Auth(), width: 320, scale: 2, locale: 'lv');
      await _tap(tester, _t(tester).profileHelpTitle);
      await _tap(tester, _t(tester).profileContactUs);
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied = (call.arguments as Map)['text'] as String;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      final address = tester
          .widget<SelectableText>(find.byType(SelectableText))
          .data;
      expect(address, 'support@splyto.eu');
      await _tap(tester, _t(tester).copyAction);
      expect(copied, address);
      expect(find.text(_t(tester).paymentCopied), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
  for (final result in ['opened', 'unavailable', 'error']) {
    testWidgets('contact email launch $result', (tester) async {
      final auth = _Auth();
      await _mount(tester, auth);
      final calls = <MethodCall>[];
      const channel = MethodChannel('plugins.flutter.io/url_launcher');
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
        call,
      ) async {
        calls.add(call);
        if (result == 'error') throw PlatformException(code: 'unavailable');
        return result == 'opened';
      });
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          channel,
          null,
        ),
      );
      final t = _t(tester);
      await _tap(tester, t.profileHelpTitle);
      await _tap(tester, t.profileContactUs);
      await _tap(tester, t.profileContactEmailAction);
      expect(calls.single.method, 'launch');
      expect(calls.single.arguments['url'], 'mailto:support@splyto.eu');
      expect(calls.single.arguments['useSafariVC'], false);
      expect(
        find.text(t.profileContactEmailUnavailable),
        result == 'opened' ? findsNothing : findsOneWidget,
      );
      expect(find.text('support@splyto.eu'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
  if (const bool.fromEnvironment('PROFILE_PREVIEWS')) {
    for (final dark in [false, true]) {
      testWidgets('profile review dark=$dark', (tester) async {
        final key = GlobalKey();
        final commands = ProfilePageCommandController();
        await _mount(
          tester,
          _Auth()..user = _Auth().user.copyWith(emailVerified: dark),
          dark: dark,
          boundary: key,
          commands: commands,
        );
        final t = _t(tester);
        final prefix = dark ? 'dark' : 'light';
        await _capture(tester, key, '$prefix-profile');
        await _tap(tester, t.profileAccountAndSecurity);
        await _capture(tester, key, '$prefix-account-security');
        await _back(tester);
        for (final item in [
          (t.profileAppearance, 'appearance'),
          (t.profileLanguage, 'language'),
        ]) {
          await _tap(tester, item.$1);
          await _capture(tester, key, '$prefix-${item.$2}');
          await _back(tester);
        }
        await _tap(tester, t.notificationsTitle);
        await _capture(tester, key, '$prefix-notifications');
        for (final item in [
          (t.profileAppBanners, 'in-app'),
          (t.profilePushNotificationsTitle, 'push'),
        ]) {
          await _tap(tester, item.$1);
          await _capture(tester, key, '$prefix-${item.$2}');
          await _back(tester);
        }
        await _back(tester);
        await _tap(tester, t.profileHelpTitle);
        await _capture(tester, key, '$prefix-help');
        await _tap(tester, t.profileContactUs);
        await _capture(tester, key, '$prefix-contact');
        await _back(tester);
        await _back(tester);
        await _tap(tester, 'Matiss Geinerts');
        await _capture(tester, key, '$prefix-edit');
        await _tap(tester, t.profileEditPaymentMethod);
        await _capture(tester, key, '$prefix-payment');
        await _tap(tester, t.profileEditBankTransferIbanSwift);
        await _capture(tester, key, '$prefix-payment-methods');
        await _back(tester);
        await _back(tester);
        commands.requestCloseEditMode();
        await tester.pumpAndSettle();
        await _tap(tester, t.profileAccountAndSecurity);
        await _capture(tester, key, '$prefix-account-security');
        for (final item in [
          (t.profileChangePassword, 'password'),
          (t.accountDeleteTitle, 'account'),
        ]) {
          await _tap(tester, item.$1);
          await _capture(tester, key, '$prefix-${item.$2}');
          await _back(tester);
        }
      });
    }
  }
}
