import 'package:flutter/material.dart';

import '../localization/l10n.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';
import 'app_text_field.dart';

/// [AppTextField] with obscured text and a visibility toggle.
class AppPasswordField extends StatefulWidget {
  const AppPasswordField({
    required this.hint,
    super.key,
    this.controller,
    this.focusNode,
    this.validator,
    this.textInputAction,
    this.onSubmitted,
    this.autofillHints = const [AutofillHints.password],
    this.enabled = true,
    this.height = AppSizes.fieldHeight,
    this.fontSize,
  });

  final String hint;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final FormFieldValidator<String>? validator;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final Iterable<String> autofillHints;
  final bool enabled;
  final double height;
  final double? fontSize;

  @override
  State<AppPasswordField> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordField> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) => AppTextField(
    hint: widget.hint,
    controller: widget.controller,
    focusNode: widget.focusNode,
    validator: widget.validator,
    textInputAction: widget.textInputAction,
    onSubmitted: widget.onSubmitted,
    autofillHints: widget.autofillHints,
    enabled: widget.enabled,
    height: widget.height,
    fontSize: widget.fontSize,
    obscureText: _obscured,
    suffix: IconButton(
      onPressed: () => setState(() => _obscured = !_obscured),
      tooltip: _obscured
          ? context.l10n.showPassword
          : context.l10n.hidePassword,
      color: context.palette.fieldHint,
      iconSize: AppSizes.iconMd,
      icon: Icon(
        _obscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
      ),
    ),
  );
}
