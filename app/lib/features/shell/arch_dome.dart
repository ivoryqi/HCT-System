import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';

/// The active tab's shape: a dome seated on the bar, with deliberately
/// uneven bottom corners so it reads as drawn rather than constructed.
class ArchDome extends StatelessWidget {
  const ArchDome({
    super.key,
    required this.child,
    this.width = HctTokens.archWidth,
    this.height = HctTokens.archHeight,
  });

  final Widget child;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [colors.primary, colors.primaryHover],
                ),
                boxShadow: [
                  BoxShadow(
                    color: colors.primary.withValues(alpha: 0.32),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
                borderRadius: BorderRadius.only(
                  // the two top radii meet in the middle, so the top is a
                  // single ellipse rather than two rounded corners
                  topLeft: Radius.elliptical(width / 2, height * 0.88),
                  topRight: Radius.elliptical(width / 2, height * 0.88),
                  bottomLeft: const Radius.circular(11),
                  bottomRight: const Radius.circular(8),
                ),
              ),
            ),
          ),
          // the sheen: a soft light on the top-left of the dome
          Positioned(
            left: 6,
            top: 4,
            width: width * 0.42,
            height: height * 0.34,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.onPrimary.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          Center(child: child),
        ],
      ),
    );
  }
}
