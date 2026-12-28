import 'package:flutter/material.dart';

import '../app/theme/tokens.dart';

/// The card everything sits on: white, 20px radius, one hairline.
class HctCard extends StatelessWidget {
  const HctCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final body = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HctTokens.radiusCard),
        border: Border.all(color: colors.border),
      ),
      child: child,
    );

    if (onTap == null) return body;
    return InkWell(
      borderRadius: BorderRadius.circular(HctTokens.radiusCard),
      onTap: onTap,
      child: body,
    );
  }
}
