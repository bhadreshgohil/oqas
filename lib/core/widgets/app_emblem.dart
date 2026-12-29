import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_effects.dart';

/// OQAS emblem: a "Q" ring that closes around an audit check mark.
///
/// [ring] and [check] go from 0 (nothing drawn) to 1 (complete), so the same
/// widget works as a static logo or as the target of an animation.
class AppEmblem extends StatelessWidget {
  const AppEmblem({
    required this.size,
    super.key,
    this.ring = 1,
    this.check = 1,
    this.checkColor = AppColors.white,
  });

  final double size;
  final double ring;
  final double check;
  final Color checkColor;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(size),
    painter: _EmblemPainter(ring: ring, check: check, checkColor: checkColor),
  );
}

class _EmblemPainter extends CustomPainter {
  const _EmblemPainter({
    required this.ring,
    required this.check,
    required this.checkColor,
  });

  final double ring;
  final double check;
  final Color checkColor;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide;
    final bounds = Offset.zero & size;
    final stroke = s * 0.105;
    final circle = Rect.fromCircle(
      center: Offset(s * 0.5, s * 0.48),
      radius: s * 0.4,
    );
    final brand = Paint()
      ..shader = AppGradients.brand.createShader(bounds)
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    if (ring > 0) {
      canvas.drawArc(
        circle,
        math.pi / 4,
        2 * math.pi * math.min(ring / 0.85, 1),
        false,
        brand,
      );
      // The tail of the "Q" follows once the ring has closed.
      final tail = ((ring - 0.85) / 0.15).clamp(0.0, 1.0);
      if (tail > 0) {
        final from = Offset(s * 0.7, s * 0.68);
        canvas.drawLine(
          from,
          Offset.lerp(from, Offset(s * 0.92, s * 0.9), tail)!,
          brand,
        );
      }
    }

    if (check > 0) {
      final path = Path()
        ..moveTo(s * 0.33, s * 0.49)
        ..lineTo(s * 0.455, s * 0.61)
        ..lineTo(s * 0.68, s * 0.37);
      final metric = path.computeMetrics().first;
      canvas.drawPath(
        metric.extractPath(0, metric.length * check.clamp(0.0, 1.0)),
        Paint()
          ..color = checkColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke * 0.85
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
  }

  @override
  bool shouldRepaint(_EmblemPainter old) =>
      old.ring != ring || old.check != check || old.checkColor != checkColor;
}
