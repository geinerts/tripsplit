import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n.dart';
import 'app_update_checker.dart';

/// Shows the "update required" page over the whole app, or a pop-up with Update and
/// Later when an update is recommended. The app below always stays in the same place
/// in the tree, so its screens and state survive while the page or pop-up is shown.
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
              Positioned.fill(
                child: AppUpdateRecommendationDialog(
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

/// Pop-up over a dimmed app: a newer version is available. Only Later closes it
/// (for three days); tapping outside does not.
class AppUpdateRecommendationDialog extends StatelessWidget {
  const AppUpdateRecommendationDialog({
    super.key,
    required this.state,
    required this.onLater,
  });

  final AppUpdateState state;
  final VoidCallback onLater;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return Stack(
      children: [
        const Positioned.fill(
          child: ModalBarrier(dismissible: false, color: Colors.black54),
        ),
        BlockSemantics(
          child: Center(
            child: AlertDialog(
              key: const ValueKey('app-update-recommended'),
              icon: const Icon(Icons.system_update_rounded),
              title: Text(t.appUpdateRecommendedTitle),
              content: Text(t.appUpdateRecommendedBody),
              scrollable: true,
              actions: [
                TextButton(
                  key: const ValueKey('app-update-later'),
                  onPressed: onLater,
                  child: Text(t.appUpdateLaterAction),
                ),
                if (state.storeUrl.isNotEmpty)
                  FilledButton(
                    key: const ValueKey('app-update-recommended-action'),
                    onPressed: () => _openStore(state.storeUrl),
                    child: Text(t.appUpdateAction),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
