import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_assets.dart';
import '../../core/constants/app_strings.dart';
import '../../core/localization/l10n.dart';
import '../../core/responsive/responsive.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/widgets.dart';
import '../../features/auth/presentation/controllers/session_controller.dart';
import '../router/app_routes.dart';

/// Header and navigation bar around every signed-in page.
class AppShell extends StatelessWidget {
  const AppShell({required this.location, required this.child, super.key});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // Landscape phones have no height to spare, so both bars become one.
    final short = MediaQuery.sizeOf(context).height < Breakpoints.shortHeight;
    final dark = context.theme.brightness == Brightness.dark;

    return Theme(
      data: AppTheme.inApp(context.theme),
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
        child: Scaffold(
          backgroundColor: context.colors.surface,
          body: SafeArea(
            child: Column(
              children: [
                _TopBar(nav: short ? _NavMenus(location: location) : null),
                if (!short)
                  Material(
                    color: context.palette.navBar,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.gutter,
                        vertical: AppSpacing.xs,
                      ),
                      child: _NavMenus(
                        location: location,
                        color: context.palette.onNavBar,
                      ),
                    ),
                  ),
                Expanded(child: child),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.nav});

  /// Navigation to show in place of the product name.
  final Widget? nav;

  @override
  Widget build(BuildContext context) {
    final dark = context.theme.brightness == Brightness.dark;
    final compact = context.screenSize == ScreenSize.compact || nav != null;

    return Material(
      color: context.colors.surface,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.gutter,
          vertical: compact ? AppSpacing.xs : AppSpacing.md,
        ),
        child: Row(
          children: [
            Image.asset(
              dark ? AppAssets.lgLogo : AppAssets.lgLogoOnLight,
              height: compact ? 32 : 44,
              filterQuality: FilterQuality.medium,
              semanticLabel: AppStrings.lgLogoLabel,
            ),
            SizedBox(width: compact ? AppSpacing.sm : AppSpacing.xl),
            Expanded(child: nav ?? _Brand(showSystemName: !compact)),
            const AppLanguageMenu(),
            const AppThemeToggle(),
            _AccountMenu(compact: compact),
          ],
        ),
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand({required this.showSystemName});

  final bool showSystemName;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: AppStrings.appName[0],
              style: TextStyle(color: context.palette.accent),
            ),
            TextSpan(text: AppStrings.appName.substring(1)),
          ],
        ),
        maxLines: 1,
        overflow: TextOverflow.clip,
        softWrap: false,
        style: context.text.titleLarge!.copyWith(height: 1.1),
      ),
      if (showSystemName)
        Text(
          AppStrings.systemName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.text.bodySmall!.copyWith(
            fontSize: 12,
            color: context.colors.onSurfaceVariant,
          ),
        ),
    ],
  );
}

class _AccountMenu extends ConsumerWidget {
  const _AccountMenu({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final username = ref.watch(sessionProvider)?.username ?? '';

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * 0.3,
      ),
      child: AppMenuButton(
        tooltip: l10n.accountMenu,
        showChevron: !compact,
        items: [
          if (compact) AppMenuItem(label: username, icon: Icons.person_rounded),
          AppMenuItem(
            label: l10n.signOut,
            icon: Icons.logout_rounded,
            onSelected: ref.read(sessionProvider.notifier).signOut,
          ),
        ],
        child: compact
            ? CircleAvatar(
                radius: 15,
                backgroundColor: context.palette.accent,
                child: Text(
                  username.isEmpty ? '' : username.characters.first,
                  textScaler: TextScaler.noScaling,
                  style: context.text.labelLarge!.copyWith(
                    color: context.colors.onPrimary,
                  ),
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.welcome,
                    maxLines: 1,
                    style: context.text.bodySmall!.copyWith(
                      fontSize: AppFontSizes.caption,
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    username,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.bodySmall!.copyWith(
                      fontWeight: AppFontWeights.bold,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _NavMenus extends StatelessWidget {
  const _NavMenus({required this.location, this.color});

  final String location;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final color = this.color ?? context.colors.onSurface;
    Widget label(IconData icon, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIcon(icon, size: AppIconSize.small, color: color),
        const SizedBox(width: AppSpacing.sm),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.text.labelSmall!.copyWith(
              letterSpacing: context.tracking(0.6),
              color: color,
            ),
          ),
        ),
      ],
    );

    return Row(
      children: [
        Flexible(
          child: AppMenuButton(
            chevronColor: color,
            // The dashboard pages are not designed yet.
            items: [AppMenuItem(label: l10n.comingSoon)],
            child: label(Icons.dashboard_rounded, l10n.navDashboard),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Flexible(
          child: AppMenuButton(
            chevronColor: color,
            items: [
              AppMenuItem(
                label: l10n.auditStatus,
                icon: Icons.fact_check_rounded,
                selected: location == AppRoutes.auditStatus,
                onSelected: () => context.go(AppRoutes.auditStatus),
              ),
            ],
            child: label(Icons.assignment_rounded, l10n.navAuditData),
          ),
        ),
      ],
    );
  }
}
