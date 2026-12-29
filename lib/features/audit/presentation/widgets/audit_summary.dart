import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/localization/l10n.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_effects.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/audit_record.dart';
import '../audit_labels.dart';
import '../controllers/audit_controller.dart';

/// Totals per status. Tapping a tile filters the list by that status.
class AuditSummary extends ConsumerWidget {
  const AuditSummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(auditResultProvider);
    final status = ref.watch(auditQueryProvider.select((q) => q.status));
    final setStatus = ref.read(auditQueryProvider.notifier).setStatus;

    final tiles = [
      _Tile(
        label: context.l10n.allAudits,
        icon: Icons.fact_check_rounded,
        color: context.palette.accent,
        count: result?.allStatuses ?? 0,
        selected: status == null,
        onTap: () => setStatus(null),
      ),
      for (final s in AuditStatus.values)
        _Tile(
          label: s.label(context.l10n),
          icon: s.icon,
          color: s.color(context),
          count: result?.statusCounts[s] ?? 0,
          selected: status == s,
          onTap: () => setStatus(status == s ? null : s),
        ),
    ];
    final columns = context.responsive(compact: 2, medium: 4);
    final gap = context.responsive(
      compact: AppSpacing.sm,
      medium: AppSpacing.lg,
    );

    return Column(
      children: [
        for (var i = 0; i < tiles.length; i += columns) ...[
          if (i > 0) SizedBox(height: gap),
          Row(
            children: [
              for (var j = i; j < i + columns; j++) ...[
                if (j > i) SizedBox(width: gap),
                Expanded(child: tiles[j]),
              ],
            ],
          ),
        ],
      ],
    );
  }
}

class _Tile extends StatefulWidget {
  const _Tile({
    required this.label,
    required this.icon,
    required this.color,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_Tile> createState() => _TileState();
}

class _TileState extends State<_Tile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.lg);
    final compact = context.screenSize == ScreenSize.compact;
    return Semantics(
      button: true,
      selected: widget.selected,
      child: AnimatedContainer(
        duration: AppMotion.fast,
        curve: AppMotion.enter,
        transform: Matrix4.translationValues(0, _hovered ? -3 : 0, 0),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: radius,
          boxShadow: AppShadows.card,
          border: Border.all(
            color: widget.selected ? widget.color : context.palette.divider,
            width: 1.5,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: widget.onTap,
            onHover: (hovered) => setState(() => _hovered = hovered),
            borderRadius: radius,
            child: Padding(
              padding: EdgeInsets.all(compact ? AppSpacing.md : AppSpacing.lg),
              child: Row(
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: widget.color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      child: AppIcon(widget.icon, color: widget.color),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TweenAnimationBuilder<int>(
                          tween: IntTween(begin: 0, end: widget.count),
                          duration: MediaQuery.disableAnimationsOf(context)
                              ? Duration.zero
                              : AppMotion.count,
                          curve: AppMotion.enter,
                          builder: (context, value, _) => Text(
                            '$value',
                            style: context.text.headlineSmall!.copyWith(
                              fontWeight: AppFontWeights.bold,
                            ),
                          ),
                        ),
                        Text(
                          widget.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.bodySmall!.copyWith(
                            fontSize: AppFontSizes.caption + 1,
                            color: context.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
