import 'package:flutter/material.dart';

import '../../../app/theme/app_design.dart';
import '../../../core/l10n/l10n.dart';

/// The Home row that announces the year summary during its season. The X
/// hides it; the summary stays in Profile.
class YearSummaryHomeBanner extends StatelessWidget {
  const YearSummaryHomeBanner({
    super.key,
    required this.year,
    required this.onOpen,
    required this.onHide,
  });

  final int year;
  final VoidCallback onOpen;
  final VoidCallback onHide;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final stroke = AppDesign.cardStroke(context);
    final muted = AppDesign.mutedColor(context);
    final card = Material(
      color: AppDesign.cardSurface(context),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: stroke),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              key: const ValueKey('year-summary-home-banner'),
              onTap: onOpen,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 10, 4, 10),
                  child: Row(
                    children: [
                      Icon(
                        Icons.public,
                        size: 22,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          t.yearSummaryBannerTitle('$year'),
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppDesign.titleColor(context),
                          ),
                        ),
                      ),
                      Icon(Icons.chevron_right, size: 20, color: muted),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Container(width: 1, height: 24, color: stroke),
          IconButton(
            key: const ValueKey('year-summary-home-banner-hide'),
            tooltip: t.yearSummaryBannerHide,
            onPressed: onHide,
            icon: Icon(Icons.close, size: 18, color: muted),
          ),
        ],
      ),
    );
    // The space above belongs to the card, so a hidden card leaves no gap.
    return Padding(padding: const EdgeInsets.only(top: 16), child: card);
  }
}
