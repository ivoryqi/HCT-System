import 'package:flutter/material.dart';

import '../app/motion.dart';
import '../app/strings.dart';
import '../app/theme/tokens.dart';
import '../data/demo.dart';

/// One place maps a severity to a colour, so the home preview and the
/// alerts screen cannot disagree about how urgent something looks.
Color alertAccent(HctPalette colors, AlertSeverity severity) =>
    switch (severity) {
      // one caution colour only: anything with a date problem is the
      // danger family, and only the informational alert is blue
      AlertSeverity.expired ||
      AlertSeverity.overdue ||
      AlertSeverity.soon =>
        colors.danger,
      AlertSeverity.upcoming => colors.info,
      AlertSeverity.resolved => colors.success,
    };

class AlertRow extends StatefulWidget {
  const AlertRow({super.key, required this.alert, this.onDismiss});

  final DemoAlert alert;
  final VoidCallback? onDismiss;

  @override
  State<AlertRow> createState() => _AlertRowState();
}

class _AlertRowState extends State<AlertRow> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final alert = widget.alert;
    final accent = alertAccent(colors, alert.severity);
    // a pointer reveals it, a keyboard reveals it, and a thumb gets it
    // without having to hover anything
    final touch = MediaQuery.sizeOf(context).width < 900;
    final showDismiss = widget.onDismiss != null &&
        (touch || _hovered || _focused);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Focus(
        onFocusChange: (v) => setState(() => _focused = v),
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
          const SizedBox(width: 4),
          AnimatedOpacity(
            opacity: showDismiss ? 1 : 0,
            duration: HctMotion.hover,
            curve: HctMotion.hoverCurve,
            child: IgnorePointer(
              ignoring: !showDismiss,
              child: IconButton(
                onPressed: widget.onDismiss,
                tooltip: S.alertDismiss,
                visualDensity: VisualDensity.compact,
                constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                iconSize: 16,
                color: colors.muted,
                icon: const Icon(Icons.close),
              ),
            ),
          ),
        ],
        ),
      ),
      ),
    );
  }
}
