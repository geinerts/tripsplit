import '../core/ui/trip_cover_image.dart';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:tripsplit/l10n/app_localizations.dart';

import 'app_dependencies.dart';
import 'locale/app_locale_scope.dart';
import 'locale/app_locale_controller.dart';
import 'router/app_router.dart';
import 'theme/theme_mode_scope.dart';
import 'theme/app_theme.dart';
import '../core/app_update/app_update_gate.dart';
import '../core/ui/app_background.dart';
import '../core/ui/app_keyboard_dismissal.dart';

class TripSplitApp extends StatefulWidget {
  const TripSplitApp({
    super.key,
    required this.dependencies,
    required this.initialRoute,
  });

  final AppDependencies dependencies;
  final String initialRoute;

  @override
  State<TripSplitApp> createState() => _TripSplitAppState();
}

class _TripSplitAppState extends State<TripSplitApp>
    with WidgetsBindingObserver {
  @override
  void didChangeLocales(List<Locale>? locales) {
    if (widget.dependencies.localeController.mode == AppLocaleMode.system) {
      _handleLocaleChanged();
    }
  }

  void _handleLocaleChanged() {
    if (widget.dependencies.authController.currentUser == null) {
      return;
    }
    unawaited(widget.dependencies.authController.syncPushRegistration());
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    LicenseRegistry.addLicense(() async* {
      yield LicenseEntryWithLineBreaks(const [
        'Inter',
      ], await rootBundle.loadString('assets/fonts/OFL.txt'));
    });
    widget.dependencies.localeController.addListener(_handleLocaleChanged);
    unawaited(widget.dependencies.themeModeController.load());
    unawaited(widget.dependencies.localeController.load());
    widget.dependencies.inviteDeepLinkController.start();
    unawaited(widget.dependencies.appUpdateChecker?.start());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(widget.dependencies.appUpdateChecker?.check());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.dependencies.localeController.removeListener(_handleLocaleChanged);
    unawaited(widget.dependencies.inviteDeepLinkController.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final router = AppRouter(widget.dependencies);
    final themeController = widget.dependencies.themeModeController;
    final localeController = widget.dependencies.localeController;

    return AppLocaleScope(
      controller: localeController,
      child: ThemeModeScope(
        controller: themeController,
        child: AnimatedBuilder(
          animation: Listenable.merge([themeController, localeController]),
          builder: (context, _) {
            return MaterialApp(
              navigatorKey: AppRouter.navigatorKey,
              title: 'Splyto',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light(),
              darkTheme: AppTheme.dark(),
              themeMode: themeController.themeMode,
              locale: localeController.locale,
              localeListResolutionCallback: (locales, _) =>
                  AppLocaleController.resolveDeviceLocale(locales),
              builder: (context, child) {
                if (child == null) {
                  return const SizedBox.shrink();
                }
                final app = TripImageCacheScope(
                  cache: widget.dependencies.tripImageCache,
                  child: AppKeyboardDismissal(
                    child: AppBackground(child: child),
                  ),
                );
                final updates = widget.dependencies.appUpdateChecker;
                return updates == null
                    ? app
                    : AppUpdateGate(checker: updates, child: app);
              },
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              initialRoute: widget.initialRoute,
              routes: router.routes,
            );
          },
        ),
      ),
    );
  }
}
