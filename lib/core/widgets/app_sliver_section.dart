import 'package:flutter/material.dart';

import '../responsive/responsive.dart';
import '../theme/app_dimensions.dart';
import 'app_reveal.dart';

/// A fixed block in an `AppSliverPage`, with its entrance animation and the
/// gap below it.
class AppSliverSection extends StatelessWidget {
  const AppSliverSection({required this.child, super.key, this.index = 0});

  final Widget child;

  /// Position in the entrance sequence.
  final int index;

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
    child: Padding(
      padding: EdgeInsets.only(
        bottom: context.responsive(
          compact: AppSpacing.md,
          medium: AppSpacing.xl,
        ),
      ),
      child: AppReveal(index: index, child: child),
    ),
  );
}

/// Waits for a reload and ignores its error, which the page itself shows.
Future<void> refreshQuietly(Future<Object?> Function() reload) async {
  try {
    await reload();
  } on Exception {
    return;
  }
}
