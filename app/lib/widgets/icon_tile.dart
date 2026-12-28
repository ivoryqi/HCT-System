import 'package:flutter/material.dart';

import '../app/theme/tokens.dart';

/// The tinted square that sits at the start of a row or a card.
class IconTile extends StatelessWidget {
  const IconTile({
    super.key,
    required this.icon,
    this.color,
    this.background,
    this.size = 44,
  });

  final IconData icon;
  final Color? color;
  final Color? background;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tint = color ?? colors.primary;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background ??
            Color.alphaBlend(tint.withValues(alpha: 0.10), colors.surface),
        borderRadius: BorderRadius.circular(HctTokens.radius),
      ),
      child: Icon(icon, size: size * 0.5, color: tint),
    );
  }
}
