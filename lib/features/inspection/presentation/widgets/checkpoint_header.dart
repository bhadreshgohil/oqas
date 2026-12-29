import 'package:flutter/material.dart';

import '../../../../core/localization/l10n.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_effects.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';

/// Title card: breadcrumb, position in the checklist, and the actions that
/// leave the inspection.
class CheckpointHeader extends StatelessWidget {
  const CheckpointHeader({
    required this.index,
    required this.total,
    required this.done,
    required this.onPrevious,
    required this.onNext,
    required this.onHold,
    required this.onAbort,
    required this.onHome,
    super.key,
  });

  /// Checkpoint on screen, or null when there is none.
  final int? index;
  final int total;

  /// Checkpoints that have a decision.
  final int done;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  /// `null` disables the button; the same goes for [onAbort].
  final VoidCallback? onHold;
  final VoidCallback? onAbort;
  final VoidCallback onHome;

  @override
  Widget build(BuildContext context) {
    final compact = context.screenSize == ScreenSize.compact;
    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Breadcrumb(onHome: onHome),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Semantics(
              header: true,
              child: Text(
                context.l10n.checkpointTitle,
                style: context.text.headlineSmall!.copyWith(
                  fontSize: compact ? 21 : null,
                  fontWeight: AppFontWeights.bold,
                ),
              ),
            ),
            if (index case final index?)
              _Position(
                label: context.l10n.positionOf(index + 1, total),
                onPrevious: onPrevious,
                onNext: onNext,
              ),
          ],
        ),
      ],
    );
    final actions = Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        _action(
          context.l10n.onHold,
          Icons.pause_rounded,
          onHold,
          context.palette.statusPending,
        ),
        _action(
          context.l10n.abort,
          Icons.block_rounded,
          onAbort,
          context.colors.error,
        ),
        _action(context.l10n.goToHome, Icons.arrow_back_rounded, onHome),
      ],
    );

    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.all(compact ? AppSpacing.lg : AppSpacing.xl),
            child: MediaQuery.sizeOf(context).width >= 1100
                ? Row(
                    children: [
                      Expanded(child: title),
                      const SizedBox(width: AppSpacing.lg),
                      actions,
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      title,
                      const SizedBox(height: AppSpacing.lg),
                      actions,
                    ],
                  ),
          ),
          TweenAnimationBuilder<double>(
            tween: Tween(end: total == 0 ? 0 : done / total),
            duration: AppMotion.reveal,
            curve: AppMotion.enter,
            builder: (context, value, _) => AppProgressBar(
              value: value,
              semanticsLabel: context.l10n.positionOf(done, total),
            ),
          ),
        ],
      ),
    );
  }

  Widget _action(
    String label,
    IconData icon,
    VoidCallback? onPressed, [
    Color? tint,
  ]) => AppButton(
    label: label,
    icon: icon,
    variant: tint == null ? AppButtonVariant.dark : AppButtonVariant.tinted,
    foreground: tint,
    height: 44,
    fontSize: AppFontSizes.small,
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
    onPressed: onPressed,
  );
}

class _Breadcrumb extends StatelessWidget {
  const _Breadcrumb({required this.onHome});

  final VoidCallback onHome;

  @override
  Widget build(BuildContext context) {
    final muted = context.text.bodySmall!.copyWith(
      fontSize: AppFontSizes.caption + 1,
      color: context.colors.onSurfaceVariant,
    );
    final slash = Text('/', style: muted);
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        InkWell(
          onTap: onHome,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(
                Icons.home_rounded,
                size: AppIconSize.small,
                color: muted.color,
              ),
              const SizedBox(width: 6),
              Text(context.l10n.home, style: muted),
            ],
          ),
        ),
        slash,
        Text(context.l10n.breadcrumbReports, style: muted),
        slash,
        Text(
          context.l10n.breadcrumbActualVsPlan.toUpperCase(),
          style: muted.copyWith(
            fontSize: AppFontSizes.caption,
            fontWeight: AppFontWeights.bold,
            letterSpacing: context.tracking(0.4),
            color: context.palette.accent,
          ),
        ),
      ],
    );
  }
}

/// "3 of 33" between two arrows.
class _Position extends StatelessWidget {
  const _Position({
    required this.label,
    required this.onPrevious,
    required this.onNext,
  });

  final String label;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    Widget arrow(IconData icon, String tooltip, VoidCallback? onPressed) =>
        IconButton(
          onPressed: onPressed,
          tooltip: tooltip,
          color: context.palette.accent,
          visualDensity: VisualDensity.compact,
          icon: Icon(icon),
        );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        arrow(
          Icons.chevron_left_rounded,
          context.l10n.previousCheckpoint,
          onPrevious,
        ),
        Flexible(
          child: AppPill(label, color: context.palette.accent, showDot: false),
        ),
        arrow(Icons.chevron_right_rounded, context.l10n.nextCheckpoint, onNext),
      ],
    );
  }
}
