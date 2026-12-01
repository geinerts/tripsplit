import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n.dart';
import 'app_update_checker.dart';

/// Shows the "update required" page over the whole app, or a small card when an
/// update is recommended. The app below always stays in the same place in the
/// tree, so its screens and state survive while the page or card is shown.
class AppUpdateGate extends StatelessWidget {
  const AppUpdateGate({super.key, required this.checker, required this.child});

  final AppUpdateChecker checker;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: checker,
      builder: (context, _) {
        final state = checker.state;
        final blocked = state.level == AppUpdateLevel.required;
        return Stack(
          children: [
            Positioned.fill(
              child: Offstage(
                offstage: blocked,
                child: TickerMode(enabled: !blocked, child: child),
              ),
            ),
            if (blocked)
              Positioned.fill(child: AppUpdateRequiredView(state: state))
            else if (checker.showRecommendation)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: AppUpdateRecommendationCard(
                  state: state,
                  onLater: checker.dismissRecommendation,
                ),
              ),
          ],
        );
      },
    );
  }
}

Future<void> _openStore(String url) async {
  final uri = Uri.tryParse(url);
  if (uri == null) return;
  try {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    // Nothing else to offer; the button stays for another try.
  }
}

/// Full-screen page that cannot be closed until a newer build is installed.
class AppUpdateRequiredView extends StatelessWidget {
  const AppUpdateRequiredView({super.key, required this.state});

  final AppUpdateState state;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return PopScope(
      canPop: false,
      child: Material(
        key: const ValueKey('app-update-required'),
        color: colors.surface,
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.system_update_rounded,
                      size: 56,
                      color: colors.primary,
                    ),
                    const SizedBox(height: 20),
                    Semantics(
                      header: true,
                      child: Text(
                        t.appUpdateRequiredTitle,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      t.appUpdateRequiredBody,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    if (state.storeUrl.isNotEmpty) ...[
                      const SizedBox(height: 28),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          key: const ValueKey('app-update-required-action'),
                          onPressed: () => _openStore(state.storeUrl),
                          child: Text(t.appUpdateAction),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small card at the bottom: a newer version is available.
class AppUpdateRecommendationCard extends StatelessWidget {
  const AppUpdateRecommendationCard({
    super.key,
    required this.state,
    required this.onLater,
  });

  final AppUpdateState state;
  final VoidCallback onLater;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Material(
            key: const ValueKey('app-update-recommended'),
            elevation: 6,
            color: colors.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(18),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Icon(Icons.system_update_rounded, color: colors.primary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          t.appUpdateRecommendedBody,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                  Wrap(
                    alignment: WrapAlignment.end,
                    spacing: 4,
                    children: [
                      TextButton(
                        key: const ValueKey('app-update-later'),
                        onPressed: onLater,
                        child: Text(t.appUpdateLaterAction),
                      ),
                      if (state.storeUrl.isNotEmpty)
                        FilledButton.tonal(
                          onPressed: () => _openStore(state.storeUrl),
                          child: Text(t.appUpdateAction),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
