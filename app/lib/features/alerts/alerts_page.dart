import 'package:flutter/material.dart';

import '../../app/motion.dart';
import '../../app/strings.dart';
import '../../app/theme/tokens.dart';
import '../../data/demo.dart';
import '../../widgets/alert_row.dart';
import '../../widgets/hct_card.dart';

/// Every alert, split into what still needs doing and what was settled.
/// The order is by urgency, not by the order the fixtures happen to sit in,
/// so an expired document is always the first thing read.
class AlertsPage extends StatefulWidget {
  const AlertsPage({super.key});

  @override
  State<AlertsPage> createState() => _AlertsPageState();
}

class _AlertsPageState extends State<AlertsPage> {
  bool _showResolved = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final open = alertsByUrgency(demoAlerts);
    final resolved = alertsByUrgency(demoResolvedAlerts);
    final shown = _showResolved ? resolved : open;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          S.alertsTitle,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: colors.text,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: colors.border),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              HctTokens.pagePadding,
              12,
              HctTokens.pagePadding,
              10,
            ),
            child: Row(
              children: [
                _AlertTab(
                  label: S.alertsNeedsAction,
                  count: open.length,
                  selected: !_showResolved,
                  onTap: () => setState(() => _showResolved = false),
                ),
                const SizedBox(width: 8),
                _AlertTab(
                  label: S.alertsResolved,
                  count: resolved.length,
                  selected: _showResolved,
                  onTap: () => setState(() => _showResolved = true),
                ),
              ],
            ),
          ),
          Expanded(
            child: shown.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        _showResolved ? S.alertsNoneResolved : S.alertsNoneOpen,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13, color: colors.muted),
                      ),
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(
                      HctTokens.pagePadding,
                      0,
                      HctTokens.pagePadding,
                      24,
                    ),
                    children: [
                      HctCard(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                        child: Column(
                          children: [
                            for (var i = 0; i < shown.length; i++) ...[
                              if (i > 0) Divider(height: 1, color: colors.border),
                              HctAppear(
                                order: i,
                                step: HctMotion.rowStagger,
                                child: AlertRow(alert: shown[i]),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _AlertTab extends StatelessWidget {
  const _AlertTab({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fg = selected ? colors.onPrimary : colors.text;

    return Expanded(
      child: Material(
        color: selected ? colors.primary : colors.surface,
        borderRadius: BorderRadius.circular(HctTokens.radius),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(HctTokens.radius),
          child: Container(
            height: HctTokens.control,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(HctTokens.radius),
              border: Border.all(
                color: selected ? colors.primary : colors.border,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: fg,
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                  decoration: BoxDecoration(
                    color: selected
                        ? colors.onPrimary.withValues(alpha: 0.20)
                        : colors.raised,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '$count',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: fg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
