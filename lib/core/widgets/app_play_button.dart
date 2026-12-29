import 'package:flutter/material.dart';

import '../theme/app_effects.dart';
import '../theme/app_palette.dart';

/// Round play button that swells under the pointer.
class AppPlayButton extends StatefulWidget {
  const AppPlayButton({
    required this.tooltip,
    required this.onPressed,
    super.key,
    this.color,
  });

  final String tooltip;
  final VoidCallback onPressed;
  final Color? color;

  @override
  State<AppPlayButton> createState() => _AppPlayButtonState();
}

class _AppPlayButtonState extends State<AppPlayButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final accent = context.palette.accent;
    return IconButton(
      onPressed: widget.onPressed,
      onHover: (hovered) => setState(() => _hovered = hovered),
      tooltip: widget.tooltip,
      hoverColor: accent.withValues(alpha: 0.12),
      icon: AnimatedScale(
        scale: _hovered ? 1.2 : 1,
        duration: AppMotion.fast,
        child: Icon(
          Icons.play_circle_fill_rounded,
          color: _hovered ? accent : widget.color,
        ),
      ),
    );
  }
}
