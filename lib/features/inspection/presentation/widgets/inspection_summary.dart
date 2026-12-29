import 'package:flutter/material.dart';

import '../../../../core/localization/l10n.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_effects.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/inspection_progress.dart';
import '../decision_labels.dart';

/// Shown once every checkpoint has a decision.
class InspectionSummary extends StatelessWidget {
  const InspectionSummary({
    required this.progress,
    required this.onReview,
    required this.onHome,
    super.key,
  });

  final InspectionProgress progress;
  final VoidCallback onReview;
  final VoidCallback onHome;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppCard(
      child: Column(
        spacing: AppSpacing.lg,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(
              begin: MediaQuery.disableAnimationsOf(context) ? 1 : 0,
              end: 1,
            ),
            duration: AppMotion.page,
            curve: AppMotion.emphasized,
            builder: (context, scale, child) =>
                Transform.scale(scale: scale, child: child),
            child: AppIcon(
              Icons.check_circle_rounded,
              size: AppIconSize.large,
              scale: 1.6,
              color: context.palette.statusSuccess,
            ),
          ),
          Text(
            l10n.inspectionComplete,
            textAlign: TextAlign.center,
            style: context.text.headlineSmall!.copyWith(
              fontWeight: AppFontWeights.bold,
            ),
          ),
          Text(
            l10n.inspectionCompleteHelp,
            textAlign: TextAlign.center,
            style: context.text.bodyMedium!.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSizes.sheetMaxWidth),
            child: Row(
              spacing: AppSpacing.md,
              children: [
                for (final decision in CheckDecision.values)
                  Expanded(
                    child: AppInsetPanel(
                      tint: decision.color(context),
                      child: Column(
                        children: [
                          Text(
                            '${progress.count(decision)}',
                            style: context.text.headlineSmall!.copyWith(
                              fontWeight: AppFontWeights.bold,
                              color: decision.color(context),
                            ),
                          ),
                          Text(
                            decision.label(l10n),
                            style: context.text.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: [
              AppButton(
                label: l10n.reviewAnswers,
                icon: Icons.fact_check_rounded,
                variant: AppButtonVariant.tonal,
                height: 46,
                onPressed: onReview,
              ),
              AppButton(
                label: l10n.goToHome,
                icon: Icons.home_rounded,
                height: 46,
                onPressed: onHome,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
