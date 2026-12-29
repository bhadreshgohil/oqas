import 'package:flutter/material.dart';

import '../localization/l10n.dart';
import '../responsive/responsive.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_effects.dart';
import '../theme/app_palette.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';
import 'app_button.dart';
import 'app_card.dart';
import 'app_divider.dart';
import 'app_icon.dart';

/// Collapsible card that lays out filter [fields] in a responsive grid.
class AppFilterPanel extends StatefulWidget {
  const AppFilterPanel({
    required this.fields,
    required this.activeCount,
    required this.onClear,
    super.key,
  });

  final List<Widget> fields;

  /// Number of filters in use, shown on the header.
  final int activeCount;
  final VoidCallback onClear;

  @override
  State<AppFilterPanel> createState() => _AppFilterPanelState();
}

class _AppFilterPanelState extends State<AppFilterPanel> {
  /// Null until toggled: open by default, except on phones where the list
  /// should be visible first.
  bool? _toggled;

  @override
  Widget build(BuildContext context) {
    final open = _toggled ?? context.screenSize != ScreenSize.compact;
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Header(
            open: open,
            active: widget.activeCount,
            onToggle: () => setState(() => _toggled = !open),
          ),
          AnimatedSize(
            duration: AppMotion.medium,
            curve: AppMotion.enter,
            alignment: Alignment.topCenter,
            child: open
                ? _Body(
                    fields: widget.fields,
                    onClear: widget.activeCount > 0 ? widget.onClear : null,
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.open,
    required this.active,
    required this.onToggle,
  });

  final bool open;
  final int active;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final muted = context.colors.onSurfaceVariant;
    final toggleLabel = open ? l10n.hideFilters : l10n.showFilters;
    return Ink(
      color: context.palette.mutedFill,
      child: InkWell(
        onTap: onToggle,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              AppIcon(Icons.filter_alt_rounded, color: context.palette.accent),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        l10n.filterTitle,
                        style: context.text.bodySmall!.copyWith(
                          fontWeight: AppFontWeights.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    AnimatedScale(
                      scale: active > 0 ? 1 : 0,
                      duration: AppMotion.fast,
                      child: CircleAvatar(
                        radius: 11,
                        backgroundColor: context.palette.accent,
                        child: Text(
                          '$active',
                          textScaler: TextScaler.noScaling,
                          style: context.text.labelSmall!.copyWith(
                            letterSpacing: 0,
                            color: context.colors.onPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (context.screenSize != ScreenSize.compact)
                Text(
                  toggleLabel,
                  style: context.text.bodySmall!.copyWith(color: muted),
                ),
              AnimatedRotation(
                turns: open ? 0 : 0.5,
                duration: AppMotion.medium,
                child: AppIcon(
                  Icons.keyboard_arrow_up_rounded,
                  color: muted,
                  semanticLabel: toggleLabel,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.fields, required this.onClear});

  final List<Widget> fields;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final columns = context.responsive(compact: 1, medium: 2, expanded: 4);
    final clear = AppButton(
      label: context.l10n.clearFilters,
      icon: Icons.restart_alt_rounded,
      variant: AppButtonVariant.tonal,
      height: 42,
      fontSize: AppFontSizes.small,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      onPressed: onClear,
    );
    // With few fields the button fits beside them, leaving the list more room.
    final inline = fields.length < columns;
    return Theme(
      data: AppTheme.outlinedFields(context.theme),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (var i = 0; i < fields.length; i += columns) ...[
              if (i > 0) const SizedBox(height: AppSpacing.lg),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (var j = i; j < i + columns; j++) ...[
                    if (j > i) const SizedBox(width: AppSpacing.lg),
                    Expanded(
                      child: j < fields.length
                          ? fields[j]
                          : inline && j == columns - 1
                          ? Align(
                              alignment: Alignment.bottomRight,
                              heightFactor: 1,
                              child: clear,
                            )
                          : const SizedBox(),
                    ),
                  ],
                ],
              ),
            ],
            if (!inline) ...[
              const SizedBox(height: AppSpacing.lg),
              const AppDivider(),
              const SizedBox(height: AppSpacing.md),
              clear,
            ],
          ],
        ),
      ),
    );
  }
}
