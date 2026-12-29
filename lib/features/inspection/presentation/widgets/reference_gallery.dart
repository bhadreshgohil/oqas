import 'package:flutter/material.dart';

import '../../../../core/localization/l10n.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_effects.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/inspection_item.dart';

/// Swipeable reference pictures with arrows and page dots.
class ReferenceGallery extends StatefulWidget {
  const ReferenceGallery(this.images, {super.key});

  final List<ReferenceImage> images;

  @override
  State<ReferenceGallery> createState() => _ReferenceGalleryState();
}

class _ReferenceGalleryState extends State<ReferenceGallery> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _show(int page) => MediaQuery.disableAnimationsOf(context)
      ? _controller.jumpToPage(page)
      : _controller.animateToPage(
          page,
          duration: AppMotion.medium,
          curve: AppMotion.enter,
        );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final images = widget.images;
    final count = images.length;
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: AppCaption(
                l10n.visualReference,
                icon: Icons.photo_library_rounded,
                iconColor: context.colors.onSurfaceVariant,
              ),
            ),
            if (count > 0)
              Text(
                l10n.imageOf(_page + 1, count),
                style: context.text.bodySmall!.copyWith(
                  fontSize: AppFontSizes.caption,
                  color: context.colors.onSurfaceVariant,
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        AspectRatio(
          aspectRatio: context.responsive(compact: 1.4, medium: 2.2),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: ColoredBox(
              color: context.palette.navBar,
              child: count == 0
                  ? _Placeholder(l10n.noReferenceImage)
                  : Stack(
                      children: [
                        PageView.builder(
                          controller: _controller,
                          itemCount: count,
                          onPageChanged: (page) => setState(() => _page = page),
                          itemBuilder: (context, i) => _Slide(images[i]),
                        ),
                        if (count > 1) ...[
                          _Arrow(
                            alignment: Alignment.centerLeft,
                            icon: Icons.chevron_left_rounded,
                            tooltip: l10n.previousImage,
                            // Wraps around, so both arrows always work.
                            onPressed: () => _show((_page - 1) % count),
                          ),
                          _Arrow(
                            alignment: Alignment.centerRight,
                            icon: Icons.chevron_right_rounded,
                            tooltip: l10n.nextImage,
                            onPressed: () => _show((_page + 1) % count),
                          ),
                        ],
                      ],
                    ),
            ),
          ),
        ),
        if (count > 1) ...[
          const SizedBox(height: AppSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < count; i++)
                AnimatedContainer(
                  duration: AppMotion.medium,
                  curve: AppMotion.enter,
                  width: i == _page ? 36 : 9,
                  height: 9,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: i == _page
                        ? context.palette.accent
                        : context.palette.divider,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _Slide extends StatelessWidget {
  const _Slide(this.image);

  final ReferenceImage image;

  @override
  Widget build(BuildContext context) {
    final placeholder = _Placeholder(image.label);
    return switch (image.url) {
      null => placeholder,
      final url => Image.network(
        url,
        fit: BoxFit.contain,
        semanticLabel: image.label,
        errorBuilder: (_, _, _) => placeholder,
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : const Center(child: AppLoader()),
      ),
    };
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final color = context.palette.onNavBar.withValues(alpha: 0.7);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 64),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppIcon(
              Icons.image_outlined,
              size: AppIconSize.large,
              color: color,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: context.text.bodyMedium!.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}

class _Arrow extends StatelessWidget {
  const _Arrow({
    required this.alignment,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final Alignment alignment;
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Align(
    alignment: alignment,
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: IconButton(
        onPressed: onPressed,
        tooltip: tooltip,
        style: IconButton.styleFrom(
          foregroundColor: context.palette.onNavBar,
          backgroundColor: const Color(0x40FFFFFF),
          side: const BorderSide(color: Color(0x40FFFFFF)),
        ),
        icon: Icon(icon),
      ),
    ),
  );
}
