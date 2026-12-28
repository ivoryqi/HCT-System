import 'package:flutter/material.dart';

import '../app/motion.dart';
import '../app/strings.dart';
import '../app/theme/tokens.dart';
import '../data/demo.dart';
import 'hct_card.dart';

/// The alerts the home screen shows: the first few in the same order the
/// audit screen uses, then a link to the rest. The headline above it counts
/// every open alert, so the two numbers come from one list.
class AlertPreviewCard extends StatelessWidget {
  const AlertPreviewCard({
    super.key,
    required this.alerts,
    required this.shown,
    required this.onSeeAll,
  });

  final List<DemoAlert> alerts;
  final int shown;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final visible = alerts.take(shown).toList();
    final rest = alerts.length - visible.length;

    return HctCard(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 10),
      child: Column(
        children: [
          for (var i = 0; i < visible.length; i++) ...[
            if (i > 0) Divider(height: 1, color: colors.border),
            _AlertRow(alert: visible[i], order: i),
          ],
          if (rest > 0) ...[
            Divider(height: 1, color: colors.border),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: onSeeAll,
                style: TextButton.styleFrom(
                  minimumSize: const Size(44, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  textStyle: const TextStyle(
                    fontFamily: 'IBM Plex Sans Arabic',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                child: Text(S.seeOthers(rest)),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// One place maps a severity to a colour, so the audit screen can reuse it
/// when it grows the same badges.
Color _accent(HctPalette colors, AlertSeverity severity) => switch (severity) {
      // one caution colour only: anything with a date problem is the
      // danger family, and only the informational alert is blue
      AlertSeverity.expired ||
      AlertSeverity.overdue ||
      AlertSeverity.soon =>
        colors.danger,
      AlertSeverity.upcoming => colors.info,
    };

class _AlertRow extends StatelessWidget {
  const _AlertRow({required this.alert, required this.order});

  final DemoAlert alert;
  final int order;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final accent = _accent(colors, alert.severity);

    return HctAppear(
      order: order,
      step: HctMotion.rowStagger,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 11),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(alert.icon, size: 17, color: accent),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    alert.title,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: colors.text,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    alert.meta,
                    style: TextStyle(fontSize: 11, color: colors.muted),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                alert.badge,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: accent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
