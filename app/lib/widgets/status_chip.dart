import 'package:flutter/material.dart';

import '../app/strings.dart';
import '../app/theme/tokens.dart';
import '../data/demo.dart';

/// The word for a status, in one place so a chip and a record sheet can
/// never call the same state by two names.
String workerStatusLabel(WorkerStatus status) => switch (status) {
      WorkerStatus.active => S.statusActive,
      WorkerStatus.available => S.statusAvailable,
      WorkerStatus.waiting => S.statusWaiting,
    };

/// Status is never colour alone: the chip always carries its word.
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final WorkerStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final label = workerStatusLabel(status);
    final (fg, bg) = switch (status) {
      WorkerStatus.active => (colors.success, colors.successTint),
      WorkerStatus.available => (colors.info, colors.infoTint),
      // waiting is a state, not a warning: neutral, so nothing on this
      // screen competes with the one caution colour
      WorkerStatus.waiting => (colors.muted, colors.raised),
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
