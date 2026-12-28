import 'package:flutter/material.dart';

import '../app/strings.dart';
import '../app/theme/tokens.dart';
import '../data/demo.dart';

/// Status is never colour alone: the chip always carries its word.
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final WorkerStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final (label, fg, bg) = switch (status) {
      WorkerStatus.active => (
          S.statusActive,
          colors.success,
          colors.successTint,
        ),
      WorkerStatus.available => (
          S.statusAvailable,
          colors.info,
          colors.infoTint,
        ),
      WorkerStatus.waiting => (
          S.statusWaiting,
          colors.warning,
          colors.raised,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: fg,
          height: 1.2,
        ),
      ),
    );
  }
}
