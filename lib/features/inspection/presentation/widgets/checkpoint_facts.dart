import 'package:flutter/material.dart';

import '../../../../core/localization/l10n.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../audit/domain/audit_record.dart';

/// Product, line and checklist being inspected.
class CheckpointFacts extends StatelessWidget {
  const CheckpointFacts(this.audit, {super.key});

  final AuditRecord audit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final compact = context.screenSize == ScreenSize.compact;
    final gap = compact ? AppSpacing.sm : AppSpacing.lg;
    final tiles = [
      _Fact(
        icon: Icons.tv_rounded,
        color: palette.statusProgress,
        label: l10n.product,
        value: audit.productName,
      ),
      _Fact(
        icon: Icons.factory_rounded,
        color: palette.statusWaiting,
        label: l10n.line,
        value: audit.lineName,
      ),
      _Fact(
        icon: Icons.check_box_rounded,
        color: palette.statusSuccess,
        label: l10n.checkListName,
        value: audit.checklistName,
      ),
    ];
    return AppCard(
      padding: EdgeInsets.all(compact ? AppSpacing.md : AppSpacing.xl),
      child: Flex(
        direction: compact ? Axis.vertical : Axis.horizontal,
        mainAxisSize: MainAxisSize.min,
        spacing: gap,
        children: [
          for (final tile in tiles) compact ? tile : Expanded(child: tile),
        ],
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => AppInsetPanel(
    child: Row(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: AppIcon(icon, color: color),
          ),
        ),
        const SizedBox(width: AppSpacing.lg),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppCaption(label),
              const SizedBox(height: 2),
              Text(
                value,
                style: context.text.bodyLarge!.copyWith(
                  fontWeight: AppFontWeights.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
