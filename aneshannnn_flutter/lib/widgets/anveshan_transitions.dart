// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/anveshan_theme.dart';

/// Shared iOS-inspired motion timings, curves, and reduced-motion helpers.
class AnveshanMotion {
  const AnveshanMotion._();

  static const Duration tabSwitch = Duration(milliseconds: 280);
  static const Duration routePush = Duration(milliseconds: 330);
  static const Duration routePop = Duration(milliseconds: 280);
  static const Duration micro = Duration(milliseconds: 180);
  static const Duration content = Duration(milliseconds: 260);

  static const Curve easeOut = Curves.easeOutCubic;
  static const Curve easeInOut = Curves.easeInOutCubic;

  static bool reducedMotion(BuildContext context) {
    return MediaQuery.maybeDisableAnimationsOf(context) ?? false;
  }

  static Duration resolve(BuildContext context, Duration normal) {
    return reducedMotion(context) ? Duration.zero : normal;
  }
}

/// iOS-inspired push/pop route with horizontal slide, subtle fade, and
/// reduced-motion accessibility support.
class AnveshanPageRoute<T> extends PageRouteBuilder<T> {
  AnveshanPageRoute({
    required WidgetBuilder builder,
    super.settings,
  }) : super(
         transitionDuration: AnveshanMotion.routePush,
         reverseTransitionDuration: AnveshanMotion.routePop,
         pageBuilder: (context, animation, secondaryAnimation) =>
             builder(context),
         transitionsBuilder: (context, animation, secondaryAnimation, child) {
           if (AnveshanMotion.reducedMotion(context)) {
             return child;
           }
           final slideTween = Tween<Offset>(
             begin: const Offset(0.16, 0),
             end: Offset.zero,
           ).chain(CurveTween(curve: AnveshanMotion.easeOut));

           final fadeTween = Tween<double>(
             begin: 0.0,
             end: 1.0,
           ).chain(CurveTween(curve: Curves.easeOut));

           final secondaryScale = Tween<double>(
             begin: 1.0,
             end: 0.97,
           ).chain(CurveTween(curve: AnveshanMotion.easeInOut));

           return ScaleTransition(
             scale: secondaryAnimation.drive(secondaryScale),
             child: SlideTransition(
               position: animation.drive(slideTween),
               child: FadeTransition(
                 opacity: animation.drive(fadeTween),
                 child: child,
               ),
             ),
           );
         },
       );
}

/// Tactile press-down scale feedback for cards, buttons, and floating controls.
class AnveshanPressable extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double pressedScale;
  final Duration duration;

  const AnveshanPressable({
    super.key,
    required this.child,
    this.onTap,
    this.pressedScale = 0.97,
    this.duration = const Duration(milliseconds: 150),
  });

  @override
  State<AnveshanPressable> createState() => _AnveshanPressableState();
}

class _AnveshanPressableState extends State<AnveshanPressable> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    final scale = (enabled && _pressed) ? widget.pressedScale : 1.0;

    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: enabled ? (_) => _setPressed(true) : null,
      onPointerUp: enabled ? (_) => _setPressed(false) : null,
      onPointerCancel: enabled ? (_) => _setPressed(false) : null,
      child: AnimatedScale(
        scale: scale,
        duration: AnveshanMotion.resolve(context, widget.duration),
        curve: AnveshanMotion.easeOut,
        child: widget.child,
      ),
    );
  }
}

/// Subtle one-shot fade and vertical slide entrance for loaded sections.
class AnveshanFadeSlideIn extends StatelessWidget {
  final Widget child;
  final Duration duration;
  final double offsetY;

  const AnveshanFadeSlideIn({
    super.key,
    required this.child,
    this.duration = AnveshanMotion.content,
    this.offsetY = 10,
  });

  @override
  Widget build(BuildContext context) {
    if (AnveshanMotion.reducedMotion(context)) {
      return child;
    }
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: duration,
      curve: AnveshanMotion.easeOut,
      builder: (context, t, builtChild) {
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * offsetY),
            child: builtChild,
          ),
        );
      },
      child: child,
    );
  }
}

/// Smoothly animates integer XP/score changes.
class AnveshanAnimatedCounter extends StatelessWidget {
  final int value;
  final TextStyle? style;
  final String prefix;
  final String suffix;

  const AnveshanAnimatedCounter({
    super.key,
    required this.value,
    this.style,
    this.prefix = '',
    this.suffix = '',
  });

  @override
  Widget build(BuildContext context) {
    if (AnveshanMotion.reducedMotion(context)) {
      return Text('$prefix$value$suffix', style: style);
    }
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: value, end: value),
      duration: const Duration(milliseconds: 350),
      curve: AnveshanMotion.easeOut,
      builder: (context, val, _) => Text('$prefix$val$suffix', style: style),
    );
  }
}

/// Lightweight dark-navy skeleton placeholder for loading cards.
class AnveshanSkeletonCard extends StatefulWidget {
  final double height;

  const AnveshanSkeletonCard({super.key, this.height = 84});

  @override
  State<AnveshanSkeletonCard> createState() => _AnveshanSkeletonCardState();
}

class _AnveshanSkeletonCardState extends State<AnveshanSkeletonCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduced = AnveshanMotion.reducedMotion(context);
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final alpha = reduced ? 0.55 : (0.45 + 0.35 * _controller.value);
        return Container(
          height: widget.height,
          decoration: BoxDecoration(
            color: AnveshanTheme.cardBg.withValues(alpha: alpha),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AnveshanTheme.border),
          ),
        );
      },
    );
  }
}
