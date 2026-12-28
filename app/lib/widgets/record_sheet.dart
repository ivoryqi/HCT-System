import 'package:flutter/material.dart';

import '../app/motion.dart';
import '../app/strings.dart';
import '../app/theme/tokens.dart';

/// A read-only record, opened from a row. Nothing here writes: the fields
/// come straight from the fixture the row was built from, and the sheet
/// says so, so a reader never mistakes it for a saved record.
Future<void> showRecordSheet(
  BuildContext context, {
  required String title,
  required String subtitle,
  required List<(String, String)> fields,
}) {
  final colors = context.colors;

  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    // enter a touch slower than it leaves, from the one motion file
    sheetAnimationStyle: AnimationStyle(
      duration: HctMotion.enter,
      reverseDuration: HctMotion.exit,
    ),
    builder: (context) => Align(
      alignment: Alignment.bottomCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Container(
          margin: const EdgeInsets.all(10),
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(HctTokens.radiusCard),
            border: Border.all(color: colors.border),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 34,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: colors.border,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: colors.text,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: colors.muted),
                ),
                const SizedBox(height: 12),
                for (final (label, value) in fields)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 96,
                          child: Text(
                            label,
                            style: TextStyle(
                              fontSize: 12,
                              color: colors.muted,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            value,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: colors.text,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 4),
                Text(
                  S.recordReadOnly,
                  style: TextStyle(fontSize: 11, color: colors.muted),
                ),
                const SizedBox(height: 10),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text(S.recordClose),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
