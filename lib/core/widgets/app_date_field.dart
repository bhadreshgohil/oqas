import 'package:flutter/material.dart';

import '../localization/l10n.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';
import '../utils/app_dates.dart';
import 'app_text_field.dart';

/// Read-only field that opens a calendar and can be cleared.
class AppDateField extends StatefulWidget {
  const AppDateField({
    required this.label,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;

  @override
  State<AppDateField> createState() => _AppDateFieldState();
}

class _AppDateFieldState extends State<AppDateField> {
  late final _controller = TextEditingController(text: _text);

  String get _text => widget.value == null ? '' : AppDates.input(widget.value!);

  @override
  void didUpdateWidget(AppDateField old) {
    super.didUpdateWidget(old);
    if (_controller.text != _text) _controller.text = _text;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: widget.value ?? now,
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 1, 12, 31),
    );
    if (picked != null && mounted) widget.onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final empty = widget.value == null;
    return AppTextField(
      label: widget.label,
      hint: context.l10n.dateHint,
      controller: _controller,
      prefixIcon: Icons.search_rounded,
      height: AppSizes.compactFieldHeight,
      readOnly: true,
      onTap: _pick,
      suffix: IconButton(
        onPressed: empty ? _pick : () => widget.onChanged(null),
        tooltip: empty ? context.l10n.pickDate : context.l10n.clearDate,
        color: context.palette.fieldHint,
        iconSize: AppSizes.iconMd * 0.9,
        icon: Icon(empty ? Icons.calendar_today_rounded : Icons.close_rounded),
      ),
    );
  }
}
