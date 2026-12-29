import 'package:flutter/material.dart';

import '../../../../core/localization/l10n.dart';
import '../../../../core/media/picked_image.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_effects.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/checkpoint_controller.dart';

/// Attaches a photo of a defect from files or the camera, with a preview.
class DefectImageField extends StatelessWidget {
  const DefectImageField({
    required this.image,
    required this.problem,
    required this.hasCamera,
    required this.onPick,
    required this.onRemove,
    super.key,
  });

  final PickedImage? image;
  final ImageProblem? problem;
  final bool hasCamera;
  final void Function({required bool camera}) onPick;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final image = this.image;
    final muted = context.colors.onSurfaceVariant;
    return AppFieldLabel(
      label: l10n.attachDefectImage,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: context.palette.mutedFill,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: context.palette.divider),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xs),
              child: Row(
                children: [
                  Flexible(
                    child: AppButton(
                      label: l10n.chooseFile,
                      variant: AppButtonVariant.tonal,
                      height: 40,
                      fontSize: AppFontSizes.small,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      onPressed: () => onPick(camera: false),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      image?.name ?? l10n.noFileChosen,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodySmall!.copyWith(color: muted),
                    ),
                  ),
                  if (hasCamera)
                    IconButton(
                      onPressed: () => onPick(camera: true),
                      tooltip: l10n.takePhoto,
                      color: context.palette.accent,
                      icon: const Icon(Icons.photo_camera_rounded),
                    ),
                ],
              ),
            ),
          ),
          CustomPaint(
            foregroundPainter: _DashedBorder(context.palette.fieldHint),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  AnimatedSwitcher(
                    duration: AppMotion.medium,
                    child: _Thumbnail(image, key: ObjectKey(image)),
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          image?.name ?? l10n.noFileChosen,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.bodySmall!.copyWith(
                            fontWeight: AppFontWeights.bold,
                          ),
                        ),
                        Text(
                          'JPG, PNG, WEBP',
                          style: context.text.bodySmall!.copyWith(
                            fontSize: AppFontSizes.caption,
                            color: muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (image != null)
                    IconButton(
                      onPressed: onRemove,
                      tooltip: l10n.removeImage,
                      color: context.colors.error,
                      icon: const Icon(Icons.delete_outline_rounded),
                    ),
                ],
              ),
            ),
          ),
          if (problem case final problem?)
            AppInlineError(switch (problem) {
              ImageProblem.unsupported => l10n.imageNotSupported,
              ImageProblem.unavailable => l10n.imageFailed,
            }),
        ],
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail(this.image, {super.key});

  static const double _size = 64;

  final PickedImage? image;

  @override
  Widget build(BuildContext context) {
    final icon = Center(
      child: AppIcon(Icons.image_rounded, color: context.palette.fieldHint),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: ColoredBox(
        color: context.palette.subtleFill,
        child: SizedBox.square(
          dimension: _size,
          child: switch (image) {
            null => icon,
            final image => Image.memory(
              image.bytes,
              fit: BoxFit.cover,
              // Decode at thumbnail size to save memory.
              cacheWidth: (_size * MediaQuery.devicePixelRatioOf(context) * 2)
                  .round(),
              errorBuilder: (_, _, _) => icon,
            ),
          },
        ),
      ),
    );
  }
}

class _DashedBorder extends CustomPainter {
  const _DashedBorder(this.color);

  static const double _dash = 5;
  static const double _gap = 4;

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final outline = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          const Radius.circular(AppRadius.md),
        ).deflate(0.5),
      );
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke;
    for (final metric in outline.computeMetrics()) {
      for (var at = 0.0; at < metric.length; at += _dash + _gap) {
        canvas.drawPath(metric.extractPath(at, at + _dash), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorder old) => old.color != color;
}
