import 'package:flutter/material.dart';

import '../app/theme/tokens.dart';

class StatTile extends StatelessWidget {
  const StatTile({super.key, required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    // the tile sizes itself; the row decides the width, so a caller can
    // put it in a grid cell or a plain row without a nested Expanded
    return Container(
        // tight: a tile is two short lines, not a panel
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 8),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(HctTokens.radiusCard),
          border: Border.all(color: colors.border),
        ),
      child: Column(
        children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: colors.text,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                color: colors.muted,
                height: 1.3,
              ),
            ),
        ],
      ),
    );
  }
}
