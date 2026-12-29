import 'package:flutter/material.dart';

import '../localization/l10n.dart';
import '../responsive/responsive.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';
import '../theme/app_typography.dart';
import 'app_card.dart';
import 'app_header.dart';
import 'app_icon.dart';
import 'app_loader.dart';

/// Title card at the top of a page, with refresh and an optional back button.
class AppPageTitle extends StatelessWidget {
  const AppPageTitle({
    required this.title,
    required this.icon,
    required this.isLoading,
    required this.onRefresh,
    super.key,
    this.onBack,
    this.details,
  });

  final String title;
  final IconData icon;
  final bool isLoading;
  final VoidCallback onRefresh;
  final VoidCallback? onBack;
  final Widget? details;

  @override
  Widget build(BuildContext context) {
    final compact = context.screenSize == ScreenSize.compact;
    final muted = context.colors.onSurfaceVariant;
    return AppCard(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? AppSpacing.lg : AppSpacing.xl,
        vertical: compact ? AppSpacing.sm : AppSpacing.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppHeader(
            title: title,
            gap: AppSpacing.md,
            titleStyle: context.text.headlineSmall!.copyWith(
              fontSize: compact ? 21 : null,
              fontWeight: AppFontWeights.bold,
            ),
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (onBack != null)
                  IconButton(
                    onPressed: onBack,
                    tooltip: context.l10n.goBack,
                    color: muted,
                    icon: const Icon(Icons.arrow_back_rounded),
                  ),
                AppIcon(
                  icon,
                  scale: compact ? 1.2 : 1.5,
                  color: context.palette.accent,
                ),
              ],
            ),
            trailing: SizedBox.square(
              dimension: AppSizes.minTapTarget,
              child: Center(
                child: isLoading
                    ? AppLoader(
                        size: AppSizes.iconMd,
                        color: context.palette.accent,
                      )
                    : IconButton(
                        onPressed: onRefresh,
                        tooltip: context.l10n.refresh,
                        color: muted,
                        icon: const Icon(Icons.refresh_rounded),
                      ),
              ),
            ),
          ),
          if (details != null)
            Padding(
              // Lines up with the arrow inside the back button.
              padding: EdgeInsets.fromLTRB(
                onBack == null ? 0 : AppSpacing.md,
                AppSpacing.sm,
                0,
                AppSpacing.sm,
              ),
              child: details,
            ),
        ],
      ),
    );
  }
}
