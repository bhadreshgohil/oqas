import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import 'app_icon.dart';

/// Small icon with a short value, such as a date or a line name.
class AppFact extends StatelessWidget {
  const AppFact(this.icon, this.text, {super.key});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      AppIcon(
        icon,
        size: AppIconSize.small,
        color: context.colors.onSurfaceVariant,
      ),
      const SizedBox(width: 6),
      Flexible(child: Text(text, style: context.text.bodySmall)),
    ],
  );
}
