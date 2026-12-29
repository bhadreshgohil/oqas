import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/localization/l10n.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../layout/login_metrics.dart';

/// Product name, tagline and feature list.
class LoginBrandPanel extends StatelessWidget {
  const LoginBrandPanel({required this.metrics, super.key});

  final LoginMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final m = metrics;
    final text = context.text;

    return ColoredBox(
      color: context.palette.glassStrong,
      child: Padding(
        // The design sets this copy slightly above centre in the wide layout.
        padding: m.layout == LoginLayout.wide
            ? m.panelPadding + EdgeInsets.only(bottom: 24 * m.scale)
            : m.panelPadding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: AppBadge(context.l10n.liveSystem, scale: m.scale),
                  ),
                ),
                AppLanguageMenu(color: context.palette.onGlass),
              ],
            ),
            SizedBox(height: m.titleSize * 0.75),
            Semantics(
              header: true,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: AppStrings.productAccent,
                        style: TextStyle(
                          fontFamily: AppFonts.display,
                          color: context.colors.primary,
                        ),
                      ),
                      const TextSpan(text: ' ${AppStrings.productName}'),
                    ],
                  ),
                  style: text.headlineLarge!.copyWith(fontSize: m.titleSize),
                ),
              ),
            ),
            SizedBox(height: m.titleSize * 0.5),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: m.taglineSize * 18.5),
              child: Text(
                context.l10n.loginTagline,
                style: text.titleMedium!.copyWith(fontSize: m.taglineSize),
              ),
            ),
            if (m.showFeatures) ...[
              SizedBox(height: m.featureGap * 2),
              for (final (i, feature) in [
                context.l10n.featureRouting,
                context.l10n.featureCycles,
                context.l10n.featureUptime,
                context.l10n.featureLatency,
              ].indexed) ...[
                if (i > 0) SizedBox(height: m.featureGap),
                _Feature(feature, metrics: m),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _Feature extends StatelessWidget {
  const _Feature(this.label, {required this.metrics});

  final String label;
  final LoginMetrics metrics;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      AppIcon(
        Icons.check_rounded,
        size: AppIconSize.small,
        scale: metrics.featureSize / 17,
        color: context.colors.primary,
      ),
      SizedBox(width: metrics.featureSize * 0.7),
      Expanded(
        child: Text(
          label,
          style: context.text.bodyLarge!.copyWith(
            fontSize: metrics.featureSize,
            color: context.palette.onGlassMuted,
          ),
        ),
      ),
    ],
  );
}
