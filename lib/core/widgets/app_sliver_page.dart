import 'package:flutter/material.dart';

import '../constants/app_strings.dart';
import '../localization/l10n.dart';
import '../responsive/responsive.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_effects.dart';
import '../theme/app_palette.dart';
import '../theme/app_typography.dart';

/// Scrolling body of a signed-in page.
///
/// Adds side gutters to [slivers], pull to refresh, a back-to-top button, the
/// legal footer, and an optional [bottomBar] that never scrolls away.
class AppSliverPage extends StatefulWidget {
  const AppSliverPage({
    required this.slivers,
    required this.onRefresh,
    super.key,
    this.bottomBar,
    this.showBackToTop = true,
  });

  final List<Widget> slivers;
  final Future<void> Function() onRefresh;
  final Widget? bottomBar;

  /// Turn off on forms, where the floating button would cover fields.
  final bool showBackToTop;

  @override
  State<AppSliverPage> createState() => _AppSliverPageState();
}

class _AppSliverPageState extends State<AppSliverPage> {
  static const double _showButtonAfter = 500;

  final _controller = ScrollController();
  bool _scrolled = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScroll);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onScroll() {
    final scrolled = _controller.offset > _showButtonAfter;
    if (scrolled != _scrolled) setState(() => _scrolled = scrolled);
  }

  void _toTop() => MediaQuery.disableAnimationsOf(context)
      ? _controller.jumpTo(0)
      : _controller.animateTo(
          0,
          duration: AppMotion.page,
          curve: AppMotion.enter,
        );

  @override
  Widget build(BuildContext context) {
    final gutter = context.gutter;
    return ColoredBox(
      color: context.theme.scaffoldBackgroundColor,
      child: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                RefreshIndicator(
                  onRefresh: widget.onRefresh,
                  color: context.palette.accent,
                  child: Scrollbar(
                    controller: _controller,
                    child: ScrollConfiguration(
                      behavior: ScrollConfiguration.of(
                        context,
                      ).copyWith(scrollbars: false),
                      child: CustomScrollView(
                        controller: _controller,
                        physics: const AlwaysScrollableScrollPhysics(),
                        slivers: [
                          SliverToBoxAdapter(child: SizedBox(height: gutter)),
                          for (final sliver in widget.slivers)
                            SliverPadding(
                              padding: EdgeInsets.symmetric(horizontal: gutter),
                              sliver: sliver,
                            ),
                          const SliverFillRemaining(
                            hasScrollBody: false,
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: _Footer(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (widget.showBackToTop)
                  // Centred, clear of the action buttons at the end of each row.
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                      child: _BackToTop(visible: _scrolled, onPressed: _toTop),
                    ),
                  ),
              ],
            ),
          ),
          if (widget.bottomBar case final bar?)
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: gutter,
                vertical: AppSpacing.md,
              ),
              decoration: BoxDecoration(
                color: context.colors.surface,
                border: Border(top: BorderSide(color: context.palette.divider)),
              ),
              child: bar,
            ),
        ],
      ),
    );
  }
}

class _BackToTop extends StatelessWidget {
  const _BackToTop({required this.visible, required this.onPressed});

  final bool visible;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    ignoring: !visible,
    child: ExcludeSemantics(
      excluding: !visible,
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: AppMotion.fast,
        child: AnimatedSlide(
          offset: Offset(0, visible ? 0 : 0.6),
          duration: AppMotion.medium,
          curve: AppMotion.enter,
          child: IconButton.filled(
            onPressed: onPressed,
            tooltip: context.l10n.backToTop,
            style: IconButton.styleFrom(
              minimumSize: const Size.square(AppSizes.minTapTarget),
              backgroundColor: context.palette.navBar,
              foregroundColor: context.palette.onNavBar,
              side: BorderSide(color: context.palette.divider),
              elevation: 4,
            ),
            icon: const Icon(Icons.arrow_upward_rounded),
          ),
        ),
      ),
    ),
  );
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    margin: const EdgeInsets.only(top: AppSpacing.xl),
    padding: EdgeInsets.fromLTRB(
      context.gutter,
      AppSpacing.lg,
      context.gutter,
      // Keeps centred text clear of the back-to-top button.
      context.screenSize == ScreenSize.compact
          ? AppSizes.minTapTarget + AppSpacing.lg * 2
          : AppSpacing.lg,
    ),
    color: context.colors.surface,
    child: Text(
      AppStrings.appCopyright,
      textAlign: context.screenSize == ScreenSize.compact
          ? TextAlign.center
          : TextAlign.end,
      style: context.text.bodySmall!.copyWith(
        fontSize: AppFontSizes.caption,
        color: context.colors.onSurfaceVariant,
      ),
    ),
  );
}
