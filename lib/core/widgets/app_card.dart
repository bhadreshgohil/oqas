import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';
import '../theme/app_effects.dart';
import '../theme/app_palette.dart';
import '../theme/app_theme.dart';

/// Standard raised surface.
class AppCard extends StatelessWidget {
  const AppCard({
    required this.child,
    super.key,
    this.padding = const EdgeInsets.all(AppSpacing.xl),
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.colors.surface,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      boxShadow: AppShadows.card,
    ),
    // The border goes on top so coloured sections cannot cover it.
    child: DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: context.palette.divider),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Material(
          type: MaterialType.transparency,
          child: Padding(padding: padding, child: child),
        ),
      ),
    ),
  );
}

/// Frosted-glass surface for use over imagery. Descendants get a theme whose
/// text and error colours stay legible on the glass.
class AppGlassCard extends StatelessWidget {
  const AppGlassCard({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.xl);
    return CustomPaint(
      painter: _OuterShadowPainter(radius, AppShadows.floating),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: AppSizes.glassBlur,
            sigmaY: AppSizes.glassBlur,
          ),
          child: DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(color: context.palette.glassBorder),
            ),
            child: Theme(data: AppTheme.onGlass(context.theme), child: child),
          ),
        ),
      ),
    );
  }
}

/// Paints shadows around a shape but never underneath it, so they do not
/// darken what shows through the glass.
class _OuterShadowPainter extends CustomPainter {
  const _OuterShadowPainter(this.radius, this.shadows);

  final BorderRadius radius;
  final List<BoxShadow> shadows;

  @override
  void paint(Canvas canvas, Size size) {
    final shape = radius.toRRect(Offset.zero & size);
    final reach = shadows.fold<double>(
      0,
      (reach, s) => math.max(
        reach,
        s.blurRadius * 2 + s.spreadRadius + s.offset.distance,
      ),
    );
    canvas
      ..save()
      ..clipPath(
        Path()
          ..fillType = PathFillType.evenOdd
          ..addRect(shape.outerRect.inflate(reach))
          ..addRRect(shape),
      );
    for (final shadow in shadows) {
      canvas.drawRRect(
        shape.shift(shadow.offset).inflate(shadow.spreadRadius),
        shadow.toPaint(),
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_OuterShadowPainter old) =>
      old.radius != radius || old.shadows != shadows;
}
