import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';

enum AppIconSize {
  small(AppSizes.iconSm),
  medium(AppSizes.iconMd),
  large(AppSizes.iconLg);

  const AppIconSize(this.value);
  final double value;
}

/// Icon with sizes and default colour taken from the design system.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.icon, {
    super.key,
    this.size = AppIconSize.medium,
    this.scale = 1,
    this.color,
    this.semanticLabel,
  });

  final IconData icon;
  final AppIconSize size;
  final double scale;
  final Color? color;

  /// Leave null for decorative icons.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => Icon(
    icon,
    size: size.value * scale,
    color: color ?? context.colors.onSurface,
    semanticLabel: semanticLabel,
  );
}
