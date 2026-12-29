import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';
import 'app_text_field.dart';

/// Form-aware dropdown that matches `AppTextField`.
class AppDropdown<T> extends StatelessWidget {
  const AppDropdown({
    required this.hint,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
    super.key,
    this.label,
    this.value,
    this.validator,
    this.required = false,
    this.errorText,
  });

  final String hint;

  /// Shown above the field when given.
  final String? label;
  final List<T> items;
  final String Function(T item) itemLabel;

  /// `null` disables the dropdown.
  final ValueChanged<T?>? onChanged;
  final T? value;
  final FormFieldValidator<T>? validator;

  /// Marks the label with an asterisk.
  final bool required;
  final String? errorText;

  @override
  Widget build(BuildContext context) => AppFieldLabel(
    label: label,
    required: required,
    child: DropdownButtonFormField<T>(
      // The form field only reads its value once, so rebuild it on change.
      key: ValueKey(value),
      initialValue: value,
      isExpanded: true,
      validator: validator,
      onChanged: onChanged,
      dropdownColor: context.colors.surface,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      icon: Icon(
        Icons.keyboard_arrow_down_rounded,
        color: context.palette.fieldHint,
      ),
      style: context.text.bodyMedium!.copyWith(
        color: context.palette.fieldText,
      ),
      decoration: InputDecoration(
        hintText: hint,
        errorText: errorText,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: 11,
        ),
      ),
      items: [
        for (final item in items)
          DropdownMenuItem(
            value: item,
            child: Text(itemLabel(item), overflow: TextOverflow.ellipsis),
          ),
      ],
    ),
  );
}
