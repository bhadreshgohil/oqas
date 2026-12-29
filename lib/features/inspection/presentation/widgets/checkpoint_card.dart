import 'package:flutter/material.dart';

import '../../../../core/localization/l10n.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/inspection_item.dart';
import 'reference_gallery.dart';

/// What to inspect: the question, its specification and reference pictures.
class CheckpointCard extends StatelessWidget {
  const CheckpointCard(this.item, {super.key});

  final InspectionItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final compact = context.screenSize == ScreenSize.compact;
    final facts = [
      _Fact(
        label: l10n.inspItem,
        icon: Icons.search_rounded,
        color: context.palette.accent,
        value: item.name,
      ),
      _Fact(
        label: l10n.spec,
        icon: Icons.description_rounded,
        color: context.palette.statusProgress,
        value: item.spec,
      ),
    ];
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Banner(number: item.number),
          Padding(
            padding: EdgeInsets.all(compact ? AppSpacing.lg : AppSpacing.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (compact)
                  Column(spacing: AppSpacing.sm, children: facts)
                else
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: AppSpacing.lg,
                      children: [
                        for (final fact in facts) Expanded(child: fact),
                      ],
                    ),
                  ),
                const SizedBox(height: AppSpacing.xl),
                ReferenceGallery(item.referenceImages),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.number});

  final int number;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return ColoredBox(
      color: palette.navBar,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.sm,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(radius: 7, backgroundColor: palette.accent),
                const SizedBox(width: AppSpacing.md),
                Flexible(
                  child: Text(
                    context.l10n.checkpointNumber(number),
                    style: context.text.titleLarge!.copyWith(
                      color: palette.onNavBar,
                    ),
                  ),
                ),
              ],
            ),
            AppPill(
              context.l10n.mandatoryStep,
              color: palette.onNavBar,
              showDot: false,
            ),
          ],
        ),
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({
    required this.label,
    required this.icon,
    required this.color,
    required this.value,
  });

  final String label;
  final IconData icon;
  final Color color;
  final String value;

  @override
  Widget build(BuildContext context) => AppInsetPanel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppCaption(label, icon: icon, iconColor: color),
        const SizedBox(height: AppSpacing.sm),
        Text(
          value,
          style: context.text.bodyLarge!.copyWith(
            fontWeight: AppFontWeights.bold,
          ),
        ),
      ],
    ),
  );
}
