import 'package:flutter/material.dart';

import '../../../../core/localization/l10n.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/inspection_item.dart';

/// Shows a dash for limits that are not set.
String formatLimit(num? value) => value?.toString() ?? '-';

/// One checklist item on narrow screens.
class InspectionCard extends StatelessWidget {
  const InspectionCard(this.item, {super.key});

  final InspectionItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final accent = context.palette.accent;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  child: Text(
                    '${item.number}',
                    style: context.text.bodySmall!.copyWith(
                      fontWeight: AppFontWeights.bold,
                      color: accent,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  item.name,
                  style: context.text.bodyMedium!.copyWith(
                    fontWeight: AppFontWeights.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _Labelled(l10n.inspMethod, item.method),
          const SizedBox(height: AppSpacing.sm),
          _Labelled(l10n.spec, item.spec),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              for (final (i, (label, value)) in [
                (l10n.lsl, item.lowerLimit),
                (l10n.usl, item.upperLimit),
                (l10n.tgt, item.target),
              ].indexed) ...[
                if (i > 0) const SizedBox(width: AppSpacing.sm),
                Expanded(child: _Limit(label, value)),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _Labelled extends StatelessWidget {
  const _Labelled(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: context.text.bodySmall!.copyWith(
          fontSize: AppFontSizes.caption,
          color: context.colors.onSurfaceVariant,
        ),
      ),
      Text(value, style: context.text.bodySmall),
    ],
  );
}

class _Limit extends StatelessWidget {
  const _Limit(this.label, this.value);

  final String label;
  final num? value;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.palette.subtleFill,
      borderRadius: BorderRadius.circular(AppRadius.md),
    ),
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        children: [
          Text(
            label,
            style: context.text.bodySmall!.copyWith(
              fontSize: AppFontSizes.caption,
              color: context.colors.onSurfaceVariant,
            ),
          ),
          Text(
            formatLimit(value),
            style: context.text.bodySmall!.copyWith(
              fontWeight: AppFontWeights.bold,
            ),
          ),
        ],
      ),
    ),
  );
}
