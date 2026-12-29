import 'package:flutter/material.dart';

import '../responsive/responsive.dart';
import '../theme/app_dimensions.dart';
import 'app_reveal_list.dart';

/// Lazy list of cards: one per row on phones, two on tablets.
class AppSliverCards extends StatelessWidget {
  const AppSliverCards({
    required this.itemCount,
    required this.itemBuilder,
    super.key,
    this.replayKey,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final Object? replayKey;

  @override
  Widget build(BuildContext context) {
    final columns = context.responsive(compact: 1, medium: 2);
    return AppRevealSliverList(
      replayKey: (replayKey, columns),
      itemCount: (itemCount / columns).ceil(),
      itemBuilder: (context, row) => Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var c = 0; c < columns; c++) ...[
              if (c > 0) const SizedBox(width: AppSpacing.md),
              Expanded(
                child: row * columns + c < itemCount
                    ? itemBuilder(context, row * columns + c)
                    : const SizedBox(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
