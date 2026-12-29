import 'package:flutter/material.dart';

import '../localization/l10n.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';
import 'app_loader.dart';

enum AppButtonVariant {
  primary,
  secondary,
  tonal,

  /// Pale fill and border in the `foreground` colour; solid when selected.
  tinted,

  /// Solid navy, as in the navigation bar.
  dark,
  text,
}

class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.expand = false,
    this.height = AppSizes.buttonHeight,
    this.fontSize,
    this.foreground,
    this.selected = false,
    this.padding = const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
  });

  final String label;

  /// `null` disables the button.
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;

  /// Shows a spinner and blocks taps while keeping the enabled colours.
  final bool isLoading;
  final bool expand;
  final double height;
  final double? fontSize;
  final Color? foreground;

  /// Marks the current choice in a group of `tinted` buttons.
  final bool selected;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isPrimary = variant == AppButtonVariant.primary;
    final isTinted = variant == AppButtonVariant.tinted;
    final tint = foreground ?? colors.primary;
    final color = isTinted
        ? (selected ? colors.surface : tint)
        : foreground ??
              switch (variant) {
                AppButtonVariant.primary => colors.onPrimary,
                AppButtonVariant.secondary ||
                AppButtonVariant.tonal => colors.onSurface,
                AppButtonVariant.dark => context.palette.onNavBar,
                AppButtonVariant.tinted ||
                AppButtonVariant.text => colors.primary,
              };

    final style = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(
        Size(expand ? double.infinity : 0, height),
      ),
      padding: WidgetStatePropertyAll(padding),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.standard,
      textStyle: WidgetStatePropertyAll(
        context.text.labelLarge!.copyWith(
          fontSize: fontSize,
          fontWeight: variant == AppButtonVariant.text ? FontWeight.w400 : null,
        ),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            isPrimary ? AppRadius.lg : AppRadius.md,
          ),
        ),
      ),
      foregroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled) && !isLoading
            ? color.withValues(alpha: 0.6)
            : color,
      ),
      backgroundColor: isPrimary
          ? WidgetStateProperty.resolveWith(
              (states) => states.contains(WidgetState.disabled) && !isLoading
                  ? colors.primary.withValues(alpha: 0.45)
                  : colors.primary,
            )
          : switch (variant) {
              AppButtonVariant.tonal => WidgetStatePropertyAll(
                context.palette.subtleFill,
              ),
              AppButtonVariant.dark => WidgetStatePropertyAll(
                context.palette.navBar,
              ),
              AppButtonVariant.tinted => WidgetStatePropertyAll(
                selected ? tint : tint.withValues(alpha: 0.08),
              ),
              _ => null,
            },
      side: isTinted
          ? WidgetStatePropertyAll(
              BorderSide(color: tint.withValues(alpha: 0.45)),
            )
          : variant == AppButtonVariant.dark
          ? WidgetStatePropertyAll(BorderSide(color: context.palette.divider))
          : null,
    );

    final child = isLoading
        ? AppLoader(size: AppSizes.iconMd, color: color)
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: AppSizes.iconMd),
                const SizedBox(width: AppSpacing.sm),
              ],
              Flexible(child: Text(label, textAlign: TextAlign.center)),
            ],
          );
    final action = isLoading ? null : onPressed;

    return Semantics(
      label: isLoading ? '$label, ${context.l10n.loading}' : null,
      selected: isTinted ? selected : null,
      child: switch (variant) {
        AppButtonVariant.primary => FilledButton(
          onPressed: action,
          style: style,
          child: child,
        ),
        AppButtonVariant.secondary => OutlinedButton(
          onPressed: action,
          style: style,
          child: child,
        ),
        AppButtonVariant.tonal ||
        AppButtonVariant.tinted ||
        AppButtonVariant.dark ||
        AppButtonVariant.text => TextButton(
          onPressed: action,
          style: style,
          child: child,
        ),
      },
    );
  }
}
