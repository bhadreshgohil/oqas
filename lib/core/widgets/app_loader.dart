import 'package:flutter/material.dart';

import '../localization/l10n.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';

/// Indeterminate spinner.
class AppLoader extends StatelessWidget {
  const AppLoader({super.key, this.size = AppSizes.iconLg, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CircularProgressIndicator(
      strokeWidth: size / 9,
      color: color ?? context.colors.primary,
      semanticsLabel: context.l10n.loading,
    ),
  );
}

/// Slim progress bar. Leave [value] null for an indeterminate bar.
class AppProgressBar extends StatelessWidget {
  const AppProgressBar({
    super.key,
    this.value,
    this.trackColor,
    this.semanticsLabel,
  });

  final double? value;
  final Color? trackColor;

  /// Defaults to "Loading".
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) => LinearProgressIndicator(
    value: value,
    minHeight: 3,
    borderRadius: BorderRadius.circular(AppRadius.sm),
    color: context.colors.primary,
    backgroundColor: trackColor ?? context.palette.divider,
    semanticsLabel: semanticsLabel ?? context.l10n.loading,
  );
}
