import 'package:flutter/material.dart';

/// Every duration and curve in the app. Nothing else declares one.
abstract final class HctMotion {
  static const enter = Duration(milliseconds: 220);
  static const exit = Duration(milliseconds: 160); // 75% of enter
  static const dissolve = Duration(milliseconds: 170);
  static const dissolveOut = Duration(milliseconds: 130);
  static const block = Duration(milliseconds: 160);
  static const blockStagger = Duration(milliseconds: 18);
  static const row = Duration(milliseconds: 150);
  static const rowStagger = Duration(milliseconds: 14);
  static const hover = Duration(milliseconds: 150);
  static const press = Duration(milliseconds: 120);
  static const page = Duration(milliseconds: 300);

  static const enterCurve = Curves.easeOutQuint;
  static const dissolveCurve = Curves.easeOutCubic;
  static const exitCurve = Curves.easeInCubic;
  static const hoverCurve = Curves.ease;

  /// Interruptible motion, never a fixed tween.
  static const spring = SpringDescription(
    mass: 1,
    stiffness: 400,
    damping: 30,
  );
}

extension HctMotionContext on BuildContext {
  /// The platform's reduce-motion setting, read once, in one place.
  HctMotionSet get motion =>
      HctMotionSet(MediaQuery.maybeDisableAnimationsOf(this) ?? false);
}

class HctMotionSet {
  const HctMotionSet(this.reduced);
  final bool reduced;

  Duration get enter => reduced ? Duration.zero : HctMotion.enter;
  Duration get exit => reduced ? Duration.zero : HctMotion.exit;
  Duration get dissolve => reduced ? Duration.zero : HctMotion.dissolve;
  Duration get dissolveOut =>
      reduced ? Duration.zero : HctMotion.dissolveOut;
  Duration get block => reduced ? Duration.zero : HctMotion.block;
  Duration get blockStagger =>
      reduced ? Duration.zero : HctMotion.blockStagger;
  Duration get row => reduced ? Duration.zero : HctMotion.row;
  Duration get rowStagger => reduced ? Duration.zero : HctMotion.rowStagger;
  Duration get page => reduced ? Duration.zero : HctMotion.page;
  Duration get fade =>
      reduced ? const Duration(milliseconds: 100) : HctMotion.enter;
}

/// Entering: fade and an 8px rise, once, when the widget first builds.
/// `order` staggers a group of these without a controller each.
class HctAppear extends StatelessWidget {
  const HctAppear({
    super.key,
    required this.child,
    this.order = 0,
    this.step = HctMotion.blockStagger,
  });

  final Widget child;
  final int order;
  final Duration step;

  @override
  Widget build(BuildContext context) {
    final motion = context.motion;
    final delay = motion.reduced ? Duration.zero : step * order;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: motion.block + delay,
      curve: Interval(
        delay.inMilliseconds / (motion.block.inMilliseconds + delay.inMilliseconds + 1),
        1,
        curve: HctMotion.enterCurve,
      ),
      builder: (context, t, child) => Opacity(
        opacity: t.clamp(0, 1),
        child: Transform.translate(
          offset: Offset(0, 10 * (1 - t)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}
