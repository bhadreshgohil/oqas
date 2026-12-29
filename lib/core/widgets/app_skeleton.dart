import 'package:flutter/material.dart';

import '../localization/l10n.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_effects.dart';
import '../theme/app_palette.dart';

/// Placeholder rows with a light sweep, shown while a list loads.
class AppSkeletonList extends StatefulWidget {
  const AppSkeletonList({
    super.key,
    this.rows = 8,
    this.rowHeight = AppSizes.tableRowHeight,
  });

  final int rows;
  final double rowHeight;

  @override
  State<AppSkeletonList> createState() => _AppSkeletonListState();
}

class _AppSkeletonListState extends State<AppSkeletonList>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: AppMotion.shimmer,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = context.palette.subtleFill;
    final light = Color.lerp(base, context.colors.surface, 0.7)!;
    return Semantics(
      label: context.l10n.loading,
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) => ShaderMask(
            blendMode: BlendMode.srcATop,
            shaderCallback: (bounds) => LinearGradient(
              begin: Alignment(-3 + 4 * _controller.value, 0),
              end: Alignment(-1 + 4 * _controller.value, 0),
              colors: [base, light, base],
            ).createShader(bounds),
            child: child,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
            child: Column(
              children: [
                for (var i = 0; i < widget.rows; i++)
                  SizedBox(
                    height: widget.rowHeight,
                    child: Center(
                      child: Container(
                        height: AppSpacing.lg,
                        decoration: BoxDecoration(
                          color: base,
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
