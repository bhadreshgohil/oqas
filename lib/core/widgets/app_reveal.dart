import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_effects.dart';

/// Fades and lifts [child] into place once, when it is first shown.
///
/// Give siblings a rising [index] to stagger them, and change the widget's key
/// to replay the entrance. Skipped when the user prefers reduced motion.
class AppReveal extends StatefulWidget {
  const AppReveal({
    required this.child,
    super.key,
    this.index = 0,
    this.enabled = true,
  });

  static const Duration _step = Duration(milliseconds: 45);

  /// Later siblings share the last delay so long lists never feel slow.
  static const int _maxSteps = 12;

  final int index;

  /// When false the child is shown at once. Only read when first built.
  final bool enabled;
  final Widget child;

  @override
  State<AppReveal> createState() => _AppRevealState();
}

class _AppRevealState extends State<AppReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _progress;
  late final Animation<Offset> _lift;

  @override
  void initState() {
    super.initState();
    final delay = AppReveal._step * math.min(widget.index, AppReveal._maxSteps);
    final total = delay + AppMotion.reveal;
    _controller = AnimationController(
      vsync: this,
      duration: total,
      value: widget.enabled ? 0 : 1,
    );
    _progress = _controller.drive(
      CurveTween(
        curve: Interval(
          delay.inMicroseconds / total.inMicroseconds,
          1,
          curve: AppMotion.enter,
        ),
      ),
    );
    _lift = _progress.drive(
      Tween(begin: const Offset(0, 18), end: Offset.zero),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else if (_controller.isDismissed) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _progress,
    child: AnimatedBuilder(
      animation: _lift,
      builder: (context, child) =>
          Transform.translate(offset: _lift.value, child: child),
      child: widget.child,
    ),
  );
}
