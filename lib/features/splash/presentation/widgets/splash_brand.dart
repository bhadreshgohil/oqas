import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_effects.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';

/// Emblem, wordmark, product line and progress bar, choreographed by [intro].
class SplashBrand extends StatelessWidget {
  SplashBrand({required this.intro, super.key})
    : _emblemFade = _part(intro, 0, 0.16),
      _emblemScale = Tween<double>(
        begin: 0.6,
        end: 1,
      ).animate(_part(intro, 0, 0.42, AppMotion.emphasized)),
      _ring = _part(intro, 0.04, 0.44, Curves.easeInOutCubic),
      _check = _part(intro, 0.42, 0.56),
      _tagline = _part(intro, 0.62, 0.8),
      _progress = _part(intro, 0.1, 1, Curves.easeInOut);

  static const double _maxEmblem = 184;

  final Animation<double> intro;
  final Animation<double> _emblemFade;
  final Animation<double> _emblemScale;
  final Animation<double> _ring;
  final Animation<double> _check;
  final Animation<double> _tagline;
  final Animation<double> _progress;

  static Animation<double> _part(
    Animation<double> parent,
    double begin,
    double end, [
    Curve curve = AppMotion.enter,
  ]) => parent.drive(CurveTween(curve: Interval(begin, end, curve: curve)));

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final emblem = math
          .min(constraints.maxWidth * 0.34, constraints.maxHeight * 0.26)
          .clamp(72.0, _maxEmblem);
      final scale = emblem / 150;

      return Center(
        child: Semantics(
          label: AppStrings.appName,
          excludeSemantics: true,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FadeTransition(
                  opacity: _emblemFade,
                  child: ScaleTransition(
                    scale: _emblemScale,
                    child: AnimatedBuilder(
                      animation: intro,
                      builder: (context, _) => AppEmblem(
                        size: emblem,
                        ring: _ring.value,
                        check: _check.value,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.xl * scale),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < AppStrings.appName.length; i++)
                      _Letter(
                        AppStrings.appName[i],
                        scale: scale,
                        animation: _part(
                          intro,
                          0.36 + i * 0.05,
                          0.56 + i * 0.05,
                        ),
                      ),
                  ],
                ),
                SizedBox(height: AppSpacing.sm * scale),
                FadeTransition(
                  opacity: _tagline,
                  child: Text(
                    '${AppStrings.productAccent} ${AppStrings.productName}',
                    style: context.text.labelSmall!
                        .scaled(math.max(scale, 0.95))
                        .copyWith(
                          color: AppColors.slateLight,
                          letterSpacing: 5 * scale,
                        ),
                  ),
                ),
                SizedBox(height: AppSpacing.xxxl * scale),
                FadeTransition(
                  opacity: _emblemFade,
                  child: SizedBox(
                    width: emblem * 1.2,
                    child: AnimatedBuilder(
                      animation: _progress,
                      builder: (context, _) => AppProgressBar(
                        value: _progress.value,
                        trackColor: AppColors.lineDark,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _Letter extends StatelessWidget {
  const _Letter(this.letter, {required this.animation, required this.scale});

  final String letter;
  final Animation<double> animation;
  final double scale;

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: animation,
    child: SlideTransition(
      position: animation.drive(
        Tween(begin: const Offset(0, 0.45), end: Offset.zero),
      ),
      child: Text(
        letter,
        style: context.text.displayLarge!
            .scaled(scale)
            .copyWith(color: AppColors.white),
      ),
    ),
  );
}
