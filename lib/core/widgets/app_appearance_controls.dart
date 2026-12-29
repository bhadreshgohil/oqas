import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../localization/app_language.dart';
import '../localization/l10n.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_effects.dart';
import '../theme/app_palette.dart';
import '../theme/app_typography.dart';
import '../theme/theme_mode_controller.dart';
import 'app_icon.dart';
import 'app_menu_button.dart';

/// Switches between the light and dark theme.
class AppThemeToggle extends ConsumerWidget {
  const AppThemeToggle({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dark = context.theme.brightness == Brightness.dark;
    return IconButton(
      tooltip: dark ? context.l10n.useLightTheme : context.l10n.useDarkTheme,
      visualDensity: VisualDensity.compact,
      onPressed: () => ref
          .read(themeModeProvider.notifier)
          .set(dark ? ThemeMode.light : ThemeMode.dark),
      icon: AnimatedSwitcher(
        duration: AppMotion.medium,
        transitionBuilder: (child, animation) => RotationTransition(
          turns: Tween<double>(begin: 0.6, end: 1).animate(animation),
          child: ScaleTransition(scale: animation, child: child),
        ),
        child: AppIcon(
          dark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
          key: ValueKey(dark),
          color: color ?? context.colors.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// Lets the user pick a language, each listed in its own script.
class AppLanguageMenu extends ConsumerWidget {
  const AppLanguageMenu({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = AppLanguage.of(context);
    final foreground = color ?? context.colors.onSurfaceVariant;
    return AppMenuButton(
      tooltip: context.l10n.language,
      chevronColor: foreground,
      items: [
        for (final language in AppLanguage.values)
          AppMenuItem(
            label: language.nativeName,
            icon: language == current ? Icons.check_rounded : Icons.translate,
            selected: language == current,
            onSelected: () => ref.read(languageProvider.notifier).set(language),
          ),
      ],
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(Icons.translate, scale: 0.85, color: foreground),
          const SizedBox(width: AppSpacing.xs),
          Text(
            current.shortName,
            maxLines: 1,
            style: context.text.bodySmall!.copyWith(
              fontSize: AppFontSizes.caption,
              fontWeight: AppFontWeights.bold,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }
}
