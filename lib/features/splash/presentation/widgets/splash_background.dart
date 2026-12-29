import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_effects.dart';

/// Dark circuit-board backdrop with light pulses, drifting sparks and a glow
/// behind the emblem.
///
/// The board never changes, so it is painted once into its own layer and only
/// the light effects repaint each frame.
class SplashBackground extends StatelessWidget {
  const SplashBackground({
    required this.ambient,
    required this.intro,
    super.key,
  });

  final Animation<double> ambient;
  final Animation<double> intro;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      const RepaintBoundary(child: CustomPaint(painter: _BoardPainter())),
      RepaintBoundary(
        child: CustomPaint(
          painter: _LightPainter(ambient: ambient, intro: intro),
        ),
      ),
    ],
  );
}

/// Circuit traces in unit coordinates, running in from the screen edges.
const List<List<Offset>> _traces = [
  [Offset(0, .16), Offset(.14, .16), Offset(.2, .24), Offset(.34, .24)],
  [Offset(0, .3), Offset(.08, .3), Offset(.13, .37), Offset(.22, .37)],
  [Offset(0, .68), Offset(.1, .68), Offset(.17, .6), Offset(.27, .6)],
  [Offset(0, .86), Offset(.2, .86), Offset(.27, .77), Offset(.4, .77)],
  [Offset(1, .12), Offset(.84, .12), Offset(.77, .2), Offset(.64, .2)],
  [Offset(1, .34), Offset(.92, .34), Offset(.87, .41), Offset(.77, .41)],
  [Offset(1, .64), Offset(.88, .64), Offset(.82, .57), Offset(.74, .57)],
  [Offset(1, .84), Offset(.8, .84), Offset(.72, .75), Offset(.61, .75)],
  [Offset(.3, 0), Offset(.3, .07), Offset(.38, .13), Offset(.38, .17)],
  [Offset(.7, 1), Offset(.7, .93), Offset(.62, .88), Offset(.62, .84)],
];

Path _tracePath(List<Offset> points, Size size) => Path()
  ..addPolygon([
    for (final p in points) p.scale(size.width, size.height),
  ], false);

class _BoardPainter extends CustomPainter {
  const _BoardPainter();

  static const double _gridStep = 44;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    canvas.drawRect(
      bounds,
      Paint()..shader = AppGradients.splash.createShader(bounds),
    );

    final grid = Paint()
      ..color = AppColors.white.withValues(alpha: 0.025)
      ..strokeWidth = 1;
    for (var x = size.width / 2 % _gridStep; x < size.width; x += _gridStep) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (var y = size.height / 2 % _gridStep; y < size.height; y += _gridStep) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    final trace = Paint()
      ..color = AppColors.brandRed.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final node = Paint()..color = AppColors.brandRed.withValues(alpha: 0.45);
    for (final points in _traces) {
      canvas
        ..drawPath(_tracePath(points, size), trace)
        ..drawCircle(points.last.scale(size.width, size.height), 3, node);
    }
  }

  @override
  bool shouldRepaint(_BoardPainter oldDelegate) => false;
}

class _LightPainter extends CustomPainter {
  _LightPainter({required this.ambient, required this.intro})
    : super(repaint: Listenable.merge([ambient, intro]));

  static const int _sparkCount = 26;
  static const int _pulsesPerCycle = 3;

  final Animation<double> ambient;
  final Animation<double> intro;

  @override
  void paint(Canvas canvas, Size size) {
    final reveal = AppMotion.enter.transform(math.min(intro.value * 2.5, 1));
    if (reveal == 0) return;
    final t = ambient.value;
    _paintGlow(canvas, size, t, reveal);
    _paintSparks(canvas, size, t, reveal);
    if (ambient.isAnimating) _paintPulses(canvas, size, t, reveal);
  }

  void _paintGlow(Canvas canvas, Size size, double t, double reveal) {
    final breathe = 1 + 0.06 * math.sin(t * 2 * math.pi * 3);
    final glow = Rect.fromCircle(
      center: Offset(size.width / 2, size.height * 0.42),
      radius: size.shortestSide * 0.62 * reveal * breathe,
    );
    canvas.drawOval(
      glow,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.brandRed.withValues(alpha: 0.26 * reveal),
            AppColors.brandRed.withValues(alpha: 0.07 * reveal),
            AppColors.brandRed.withValues(alpha: 0),
          ],
          stops: const [0, 0.5, 1],
        ).createShader(glow),
    );
  }

  void _paintSparks(Canvas canvas, Size size, double t, double reveal) {
    final paint = Paint();
    for (var i = 0; i < _sparkCount; i++) {
      // Irrational steps scatter the sparks evenly without a random source.
      final x = i * 0.618034 % 1;
      final life = (i * 0.754878 + t * (1 + i % 2)) % 1;
      final alpha = math.sin(life * math.pi) * 0.5 * reveal;
      paint.color = (i % 3 == 0 ? AppColors.white : AppColors.brandRed)
          .withValues(alpha: alpha);
      canvas.drawCircle(
        Offset(
          (x + 0.015 * math.sin((life + x) * 2 * math.pi)) * size.width,
          (1 - life) * size.height,
        ),
        0.8 + i % 3 * 0.6,
        paint,
      );
    }
  }

  void _paintPulses(Canvas canvas, Size size, double t, double reveal) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2.2;
    for (final (i, points) in _traces.indexed) {
      final head = (t * _pulsesPerCycle + i * 0.37) % 1 * 1.3;
      final metric = _tracePath(points, size).computeMetrics().first;
      paint.color = AppColors.brandRed.withValues(alpha: 0.9 * reveal);
      canvas.drawPath(
        metric.extractPath(
          math.max(head - 0.22, 0) * metric.length,
          math.min(head, 1) * metric.length,
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_LightPainter old) =>
      old.ambient != ambient || old.intro != intro;
}
