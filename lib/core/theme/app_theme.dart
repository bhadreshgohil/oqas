import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_dimensions.dart';
import 'app_palette.dart';
import 'app_typography.dart';

/// Single source of truth for the light and dark [ThemeData].
abstract final class AppTheme {
  static final ThemeData light = _build(
    brightness: Brightness.light,
    palette: AppPalette.light,
    background: AppColors.mist,
    surface: AppColors.white,
    onSurface: AppColors.ink,
    onSurfaceVariant: AppColors.slate,
    error: AppColors.errorLight,
    onError: AppColors.white,
  );

  static final ThemeData dark = _build(
    brightness: Brightness.dark,
    palette: AppPalette.dark,
    background: AppColors.night,
    surface: AppColors.nightRaised,
    onSurface: AppColors.white,
    onSurfaceVariant: AppColors.slateLight,
    error: AppColors.errorDark,
    onError: AppColors.ink,
  );

  /// Adapts [base] for content that sits on a frosted-glass panel.
  static ThemeData onGlass(ThemeData base) {
    final palette = base.extension<AppPalette>()!;
    final errorBorder = _border(palette.onGlassError, 2);
    return base.copyWith(
      textTheme: base.textTheme.apply(
        bodyColor: palette.onGlass,
        displayColor: palette.onGlass,
      ),
      inputDecorationTheme: base.inputDecorationTheme.copyWith(
        errorStyle: base.textTheme.bodySmall!.copyWith(
          color: palette.onGlassError,
        ),
        errorBorder: errorBorder,
        focusedErrorBorder: errorBorder,
      ),
    );
  }

  /// Adapts [base] for signed-in pages, which use the LG crimson.
  static ThemeData inApp(ThemeData base) => base.copyWith(
    colorScheme: base.colorScheme.copyWith(
      primary: base.extension<AppPalette>()!.accent,
    ),
  );

  /// Adapts [base] for bordered fields on plain surfaces, as in filter forms.
  static ThemeData outlinedFields(ThemeData base) {
    final palette = base.extension<AppPalette>()!;
    OutlineInputBorder border(Color color, [double width = 1]) =>
        _border(color, width, AppRadius.md);
    return base.copyWith(
      // Desktop density would shrink plain fields but not those with buttons.
      visualDensity: VisualDensity.standard,
      inputDecorationTheme: base.inputDecorationTheme.copyWith(
        fillColor: base.colorScheme.surface,
        enabledBorder: border(palette.divider),
        disabledBorder: border(palette.divider),
        focusedBorder: border(palette.accent, 2),
      ),
    );
  }

  static OutlineInputBorder _border(
    Color color, [
    double width = 1,
    double radius = AppRadius.lg,
  ]) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(radius),
    borderSide: BorderSide(color: color, width: width),
  );

  static ThemeData _build({
    required Brightness brightness,
    required AppPalette palette,
    required Color background,
    required Color surface,
    required Color onSurface,
    required Color onSurfaceVariant,
    required Color error,
    required Color onError,
  }) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.brandRed,
          brightness: brightness,
        ).copyWith(
          primary: AppColors.brandRed,
          onPrimary: AppColors.white,
          surface: surface,
          onSurface: onSurface,
          onSurfaceVariant: onSurfaceVariant,
          error: error,
          onError: onError,
          outline: palette.divider,
        );
    final text = AppTypography.textTheme(onSurface);
    final rounded = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.lg),
    );

    return ThemeData(
      colorScheme: scheme,
      fontFamily: AppFonts.body,
      fontFamilyFallback: AppFonts.fallback,
      textTheme: text,
      scaffoldBackgroundColor: background,
      extensions: [palette],
      dividerTheme: DividerThemeData(
        color: palette.divider,
        thickness: AppSizes.hairline,
        space: AppSizes.hairline,
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: surface,
        surfaceTintColor: Colors.transparent,
        textStyle: text.bodySmall,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: BorderSide(color: palette.divider),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        shape: rounded,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        constraints: const BoxConstraints(maxWidth: AppSizes.sheetMaxWidth),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.xl),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: palette.fieldFill,
        hintStyle: text.bodyMedium!.copyWith(color: palette.fieldHint),
        errorStyle: text.bodySmall!.copyWith(color: error),
        errorMaxLines: 2,
        border: _border(Colors.transparent),
        enabledBorder: _border(Colors.transparent),
        disabledBorder: _border(Colors.transparent),
        focusedBorder: _border(AppColors.brandRed, 2),
        errorBorder: _border(error, 2),
        focusedErrorBorder: _border(error, 2),
      ),
    );
  }
}
