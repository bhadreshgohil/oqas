import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';
import 'app_text_field.dart';

/// Search field that offers matching [options] while the user types.
/// Free text is allowed too.
class AppSuggestField extends StatefulWidget {
  const AppSuggestField({
    required this.label,
    required this.hint,
    required this.value,
    required this.onChanged,
    super.key,
    this.options = const [],
  });

  final String label;
  final String hint;
  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;

  @override
  State<AppSuggestField> createState() => _AppSuggestFieldState();
}

class _AppSuggestFieldState extends State<AppSuggestField> {
  static const double _maxMenuHeight = 240;

  late final _controller = TextEditingController(text: widget.value);
  final _focus = FocusNode();

  @override
  void didUpdateWidget(AppSuggestField old) {
    super.didUpdateWidget(old);
    // Follow changes made elsewhere, such as "Clear Filters".
    if (widget.value != _controller.text) _controller.text = widget.value;
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  Iterable<String> _matches(TextEditingValue input) {
    final text = input.text.trim().toLowerCase();
    final matches = widget.options
        .where((o) => o.toLowerCase().contains(text))
        .toList();
    final alreadyChosen =
        matches.length == 1 && matches.single.toLowerCase() == text;
    return alreadyChosen ? const [] : matches;
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => RawAutocomplete<String>(
      textEditingController: _controller,
      focusNode: _focus,
      optionsBuilder: _matches,
      onSelected: widget.onChanged,
      fieldViewBuilder: (context, controller, focus, onSubmitted) =>
          AppTextField(
            label: widget.label,
            hint: widget.hint,
            controller: controller,
            focusNode: focus,
            prefixIcon: Icons.search_rounded,
            autocorrect: false,
            height: AppSizes.compactFieldHeight,
            textInputAction: TextInputAction.search,
            onChanged: widget.onChanged,
            onSubmitted: (_) => onSubmitted(),
          ),
      optionsViewBuilder: (context, onSelected, options) => Align(
        alignment: Alignment.topLeft,
        child: Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xs),
          child: Material(
            elevation: 6,
            color: context.colors.surface,
            surfaceTintColor: Colors.transparent,
            clipBehavior: Clip.antiAlias,
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: constraints.maxWidth,
                maxHeight: _maxMenuHeight,
              ),
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                shrinkWrap: true,
                children: [
                  for (final (i, option) in options.indexed)
                    InkWell(
                      onTap: () => onSelected(option),
                      child: Container(
                        color: i == AutocompleteHighlightedOption.of(context)
                            ? context.palette.subtleFill
                            : null,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                          vertical: AppSpacing.md,
                        ),
                        child: Text(option, style: context.text.bodySmall),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
