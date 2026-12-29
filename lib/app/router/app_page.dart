import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_effects.dart';

/// Default page transition: the new page fades in while settling into place,
/// and the page it covers zooms slightly towards the viewer.
class AppPage<T> extends CustomTransitionPage<T> {
  AppPage({required GoRouterState state, required super.child})
    : super(
        key: state.pageKey,
        name: state.uri.path,
        transitionDuration: AppMotion.page,
        reverseTransitionDuration: AppMotion.page,
        transitionsBuilder: _transition,
      );

  static final Animatable<double> _curve = CurveTween(curve: AppMotion.enter);
  static final Animatable<double> _settle = Tween<double>(
    begin: 1.04,
    end: 1,
  ).chain(_curve);
  static final Animatable<double> _zoomAway = Tween<double>(
    begin: 1,
    end: 1.12,
  ).chain(_curve);

  static Widget _transition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final fade = FadeTransition(opacity: animation.drive(_curve), child: child);
    if (MediaQuery.disableAnimationsOf(context)) return fade;
    return ScaleTransition(
      scale: secondaryAnimation.drive(_zoomAway),
      child: ScaleTransition(scale: animation.drive(_settle), child: fade),
    );
  }
}
