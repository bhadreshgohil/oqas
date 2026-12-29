import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';

/// Hairline divider, optionally with a centred [label].
class AppDivider extends StatelessWidget {
  const AppDivider({super.key, this.color, this.label})
    : axis = Axis.horizontal;

  /// Fills the height given by its parent.
  const AppDivider.vertical({super.key, this.color})
    : axis = Axis.vertical,
      label = null;

  final Axis axis;
  final Color? color;
  final String? label;

  @override
  Widget build(BuildContext context) {
    if (axis == Axis.vertical) {
      return VerticalDivider(width: AppSizes.hairline, color: color);
    }
    final line = Divider(color: color);
    final label = this.label;
    if (label == null) return line;
    return Row(
      children: [
        Expanded(child: line),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(label, style: Theme.of(context).textTheme.bodySmall),
        ),
        Expanded(child: line),
      ],
    );
  }
}
