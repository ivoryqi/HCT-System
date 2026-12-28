import 'package:flutter/material.dart';

import '../app/motion.dart';
import '../app/theme/tokens.dart';

/// A row that can be opened. It answers the pointer and the keyboard the
/// same way: a quiet wash on hover, a focus ring when it holds focus, so a
/// row that leads somewhere looks like one before it is clicked.
class RowButton extends StatefulWidget {
  const RowButton({
    super.key,
    required this.child,
    required this.onTap,
    this.radius = 12,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
  });

  final Widget child;
  final VoidCallback? onTap;
  final double radius;
  final EdgeInsetsGeometry padding;

  @override
  State<RowButton> createState() => _RowButtonState();
}

class _RowButtonState extends State<RowButton> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final live = widget.onTap != null;

    return MouseRegion(
      cursor: live ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Focus(
        onFocusChange: (v) => setState(() => _focused = v),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(widget.radius),
            hoverColor: Colors.transparent,
            child: AnimatedContainer(
              duration: HctMotion.hover,
              curve: HctMotion.hoverCurve,
              padding: widget.padding,
              decoration: BoxDecoration(
                color: live && (_hovered || _focused)
                    ? colors.raised
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(widget.radius),
                border: Border.all(
                  color: _focused ? colors.primary : Colors.transparent,
                ),
              ),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}
