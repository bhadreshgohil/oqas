import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';
import '../theme/app_typography.dart';

/// Themed text field with a fixed resting [height] that grows with the
/// user's text size.
class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.hint,
    super.key,
    this.label,
    this.prefixIcon,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.controller,
    this.focusNode,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.onSubmitted,
    this.autofillHints,
    this.suffix,
    this.obscureText = false,
    this.autocorrect = true,
    this.enabled = true,
    this.height = AppSizes.fieldHeight,
    this.fontSize,
    this.lines = 1,
    this.errorText,
    this.helperText,
  });

  static const double _lineHeight = 1.3;

  final String hint;

  /// Shown above the field when given.
  final String? label;
  final IconData? prefixIcon;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final bool readOnly;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final Iterable<String>? autofillHints;
  final Widget? suffix;
  final bool obscureText;
  final bool autocorrect;
  final bool enabled;
  final double height;
  final double? fontSize;

  /// Lines visible at rest; more than one allows line breaks.
  final int lines;
  final String? errorText;
  final String? helperText;

  @override
  Widget build(BuildContext context) {
    final style = context.text.bodyMedium!.copyWith(
      color: context.palette.fieldText,
      fontSize: fontSize,
      height: _lineHeight,
    );
    final line =
        MediaQuery.textScalerOf(context).scale(style.fontSize!) * _lineHeight;
    final inset = math.max(AppSpacing.sm, (height - line) / 2);

    final field = TextFormField(
      controller: controller,
      focusNode: focusNode,
      validator: validator,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      onFieldSubmitted: onSubmitted,
      onChanged: onChanged,
      onTap: onTap,
      readOnly: readOnly,
      autofillHints: autofillHints,
      obscureText: obscureText,
      autocorrect: autocorrect && !obscureText,
      enableSuggestions: autocorrect && !obscureText,
      enabled: enabled,
      minLines: lines,
      maxLines: lines == 1 ? 1 : lines + 3,
      style: style,
      decoration: InputDecoration(
        isDense: true,
        hintText: hint,
        errorText: errorText,
        helperText: helperText,
        helperMaxLines: 2,
        hintStyle: style.copyWith(color: context.palette.fieldHint),
        contentPadding: EdgeInsets.symmetric(horizontal: 17, vertical: inset),
        prefixIcon: prefixIcon == null
            ? null
            : Icon(
                prefixIcon,
                size: AppSizes.iconMd,
                color: context.palette.fieldHint,
              ),
        prefixIconConstraints: const BoxConstraints(
          minWidth: AppSizes.minTapTarget,
        ),
        suffixIcon: suffix,
        suffixIconConstraints: BoxConstraints(
          minWidth: AppSizes.minTapTarget,
          maxHeight: math.max(height, line + inset * 2),
        ),
      ),
    );
    return AppFieldLabel(label: label, child: field);
  }
}

/// Puts an optional [label] above a form field.
class AppFieldLabel extends StatelessWidget {
  const AppFieldLabel({
    required this.label,
    required this.child,
    super.key,
    this.required = false,
  });

  final String? label;

  /// Adds a red asterisk.
  final bool required;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final label = this.label;
    if (label == null) return child;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: label,
            children: [
              if (required)
                TextSpan(
                  text: ' *',
                  style: TextStyle(color: context.colors.error),
                ),
            ],
          ),
          style: context.text.bodySmall!.copyWith(
            fontWeight: AppFontWeights.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        child,
      ],
    );
  }
}
