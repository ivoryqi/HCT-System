import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/motion.dart';
import '../app/strings.dart';
import '../app/theme/tokens.dart';
import '../data/demo.dart';
import '../features/alerts/dismissed_alerts.dart';
import 'alert_row.dart';
import 'hct_card.dart';

/// The alerts the home screen shows: the first few in the same order the
/// audit screen uses, then a link to the rest. The headline above it counts
/// every open alert, so the two numbers come from one list.
class AlertPreviewCard extends ConsumerWidget {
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
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final dismissed = ref.watch(dismissedAlertsProvider);
    final open = alerts.where((a) => !dismissed.contains(a)).toList();
    final visible = open.take(shown).toList();
    final rest = open.length - visible.length;

    return HctCard(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 10),
      child: Column(
        children: [
          for (var i = 0; i < visible.length; i++) ...[
            if (i > 0) Divider(height: 1, color: colors.border),
            HctAppear(
              order: i,
              step: HctMotion.rowStagger,
              child: AlertRow(
                alert: visible[i],
                onDismiss: () => ref
                    .read(dismissedAlertsProvider.notifier)
                    .hide(visible[i]),
              ),
            ),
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
