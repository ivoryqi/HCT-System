import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';

/// The active tab's shape: a dome seated on the bar, with deliberately
/// uneven bottom corners so it reads as drawn rather than constructed.
///
/// Flat, per the approved revision: one accent tint, no gradient, no sheen,
/// no shadow. The shape is the only thing carrying the selection.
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
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.primaryTint,
          borderRadius: BorderRadius.only(
            // the two top radii meet in the middle, so the top is a
            // single ellipse rather than two rounded corners
            topLeft: Radius.elliptical(width / 2, height * 0.88),
            topRight: Radius.elliptical(width / 2, height * 0.88),
            bottomLeft: const Radius.circular(11),
            bottomRight: const Radius.circular(8),
          ),
        ),
        child: Center(child: child),
      ),
    );
  }
}
