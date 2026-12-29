import 'package:flutter/material.dart';

import '../localization/l10n.dart';
import '../responsive/responsive.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';
import 'app_bottom_sheet.dart';
import 'app_button.dart';

abstract final class AppDialog {
  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required Widget child,
    List<Widget> actions = const [],
  }) => showDialog<T>(
    context: context,
    builder: (context) => AlertDialog(
      scrollable: true,
      constraints: const BoxConstraints(maxWidth: AppSizes.dialogMaxWidth),
      title: Text(title, style: context.text.titleLarge),
      content: child,
      actions: actions,
    ),
  );

  /// Shows [child] in a bottom sheet on phones and in a dialog elsewhere,
  /// with a single button that closes it.
  static Future<void> adaptive(
    BuildContext context, {
    required String title,
    required Widget child,
  }) {
    Widget close({required bool expand}) => Builder(
      builder: (context) => AppButton(
        label: context.l10n.ok,
        variant: AppButtonVariant.tonal,
        expand: expand,
        onPressed: () => Navigator.of(context).pop(),
      ),
    );

    if (context.screenSize == ScreenSize.compact) {
      return AppBottomSheet.show<void>(
        context,
        title: title,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            child,
            const SizedBox(height: AppSpacing.xl),
            close(expand: true),
          ],
        ),
      );
    }
    return show<void>(
      context,
      title: title,
      child: child,
      actions: [close(expand: false)],
    );
  }

  /// Asks before something that cannot be undone. True when confirmed.
  static Future<bool> confirm(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmLabel,
    required String cancelLabel,
  }) async =>
      await show<bool>(
        context,
        title: title,
        child: Text(message),
        actions: [
          for (final (label, value) in [
            (cancelLabel, false),
            (confirmLabel, true),
          ])
            Builder(
              builder: (context) => AppButton(
                label: label,
                height: 44,
                variant: value
                    ? AppButtonVariant.tinted
                    : AppButtonVariant.tonal,
                foreground: value ? context.colors.error : null,
                selected: value,
                onPressed: () => Navigator.of(context).pop(value),
              ),
            ),
        ],
      ) ??
      false;

  /// Shows a short text message.
  static Future<void> message(
    BuildContext context, {
    required String title,
    required String message,
  }) => adaptive(
    context,
    title: title,
    child: Builder(
      builder: (context) => Text(
        message,
        style: context.text.bodyMedium!.copyWith(
          color: context.colors.onSurfaceVariant,
        ),
      ),
    ),
  );
}
