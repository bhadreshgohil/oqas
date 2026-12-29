import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';
import '../theme/app_effects.dart';
import '../theme/app_palette.dart';
import 'app_icon.dart';

class AppMenuItem {
  const AppMenuItem({
    required this.label,
    this.icon,
    this.onSelected,
    this.selected = false,
  });

  final String label;
  final IconData? icon;

  /// `null` disables the item.
  final VoidCallback? onSelected;
  final bool selected;
}

/// Opens an animated menu under [child]; the chevron turns while it is open.
class AppMenuButton extends StatefulWidget {
  const AppMenuButton({
    required this.items,
    required this.child,
    super.key,
    this.chevronColor,
    this.tooltip,
    this.showChevron = true,
  });

  final List<AppMenuItem> items;
  final Widget child;
  final Color? chevronColor;
  final String? tooltip;
  final bool showChevron;

  @override
  State<AppMenuButton> createState() => _AppMenuButtonState();
}

class _AppMenuButtonState extends State<AppMenuButton> {
  bool _open = false;

  void _setOpen(bool value) => setState(() => _open = value);

  @override
  Widget build(BuildContext context) => PopupMenuButton<AppMenuItem>(
    tooltip: widget.tooltip ?? '',
    position: PopupMenuPosition.under,
    offset: const Offset(0, AppSpacing.xs),
    borderRadius: BorderRadius.circular(AppRadius.sm),
    onOpened: () => _setOpen(true),
    onCanceled: () => _setOpen(false),
    onSelected: (item) {
      _setOpen(false);
      item.onSelected?.call();
    },
    itemBuilder: (context) => [
      for (final item in widget.items)
        PopupMenuItem(
          value: item,
          enabled: item.onSelected != null,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (item.icon != null) ...[
                AppIcon(
                  item.icon!,
                  scale: 0.85,
                  color: item.selected
                      ? context.palette.accent
                      : context.colors.onSurfaceVariant,
                ),
                const SizedBox(width: AppSpacing.md),
              ],
              Flexible(
                child: Text(
                  item.label,
                  style: context.text.bodySmall!.copyWith(
                    color: item.selected
                        ? context.palette.accent
                        : item.onSelected == null
                        ? context.colors.onSurfaceVariant
                        : null,
                  ),
                ),
              ),
            ],
          ),
        ),
    ],
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(child: widget.child),
          if (widget.showChevron) ...[
            const SizedBox(width: AppSpacing.xs),
            AnimatedRotation(
              turns: _open ? 0.5 : 0,
              duration: AppMotion.fast,
              child: AppIcon(
                Icons.keyboard_arrow_down_rounded,
                scale: 0.9,
                color: widget.chevronColor ?? context.colors.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    ),
  );
}
