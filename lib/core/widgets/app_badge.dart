import 'package:flutter/material.dart';

import '../localization/l10n.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';
import '../theme/app_typography.dart';

/// Small solid label, such as "LIVE SYSTEM".
class AppBadge extends StatelessWidget {
  const AppBadge(this.label, {super.key, this.scale = 1});

  final String label;
  final double scale;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.colors.primary,
      borderRadius: BorderRadius.circular(AppRadius.sm),
    ),
    child: Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 15 * scale,
        vertical: 5 * scale,
      ),
      child: Text(
        label,
        style: context.text.labelSmall!
            .scaled(scale)
            .copyWith(
              color: context.colors.onPrimary,
              letterSpacing: context.tracking(1.5 * scale),
            ),
      ),
    ),
  );
}
