import 'package:flutter/material.dart';

import '../localization/l10n.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';

/// Quiet bordered area inside an `AppCard`.
class AppInsetPanel extends StatelessWidget {
  const AppInsetPanel({required this.child, super.key, this.tint});

  final Widget child;

  /// Washes the panel in this colour.
  final Color? tint;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(AppSpacing.lg),
    decoration: BoxDecoration(
      color: tint?.withValues(alpha: 0.06) ?? context.palette.mutedFill,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      border: Border.all(
        color: tint?.withValues(alpha: 0.2) ?? context.palette.divider,
      ),
    ),
    child: child,
  );
}

/// Small capitals label above a value, with an optional icon.
class AppCaption extends StatelessWidget {
  const AppCaption(this.label, {super.key, this.icon, this.iconColor});

  final String label;
  final IconData? icon;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      if (icon != null) ...[
        Icon(icon, size: AppSizes.iconSm, color: iconColor),
        const SizedBox(width: AppSpacing.sm),
      ],
      Expanded(
        child: Text(
          label.toUpperCase(),
          style: context.text.labelSmall!.copyWith(
            letterSpacing: context.tracking(0.6),
            color: context.colors.onSurfaceVariant,
          ),
        ),
      ),
    ],
  );
}
