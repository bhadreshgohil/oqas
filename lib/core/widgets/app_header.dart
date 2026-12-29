import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';

/// Section or page header with optional leading and trailing content.
class AppHeader extends StatelessWidget {
  const AppHeader({
    required this.title,
    super.key,
    this.leading,
    this.trailing,
    this.subtitle,
    this.titleStyle,
    this.gap = AppSpacing.lg,
  });

  final String title;
  final Widget? leading;
  final Widget? trailing;
  final String? subtitle;
  final TextStyle? titleStyle;
  final double gap;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      if (leading != null) ...[leading!, SizedBox(width: gap)],
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              header: true,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  title,
                  style: titleStyle ?? context.text.headlineSmall,
                ),
              ),
            ),
            if (subtitle != null)
              Text(subtitle!, style: context.text.bodySmall),
          ],
        ),
      ),
      if (trailing != null) ...[SizedBox(width: gap), trailing!],
    ],
  );
}
