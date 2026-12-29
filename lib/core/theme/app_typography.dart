import 'package:flutter/material.dart';

/// Font families bundled in `assets/fonts`.
abstract final class AppFonts {
  static const String body = 'Arimo';
  static const String display = 'ArchivoBlack';

  /// Used for scripts the body font does not cover.
  static const List<String> fallback = [
    'NotoSansDevanagari',
    'NotoSansGujarati',
  ];
}

/// Weights available in the bundled fonts.
abstract final class AppFontWeights {
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight bold = FontWeight.w700;
}

abstract final class AppFontSizes {
  static const double caption = 13;
  static const double small = 15;
  static const double body = 16;
  static const double bodyLarge = 18;
  static const double title = 20;
  static const double headline = 26;
  static const double hero = 36;
  static const double wordmark = 52;
}

abstract final class AppTypography {
  static TextTheme textTheme(Color color) {
    TextStyle style(
      double size, {
      FontWeight weight = AppFontWeights.regular,
      double height = 1.3,
      double spacing = 0,
      String family = AppFonts.body,
    }) => TextStyle(
      fontFamily: family,
      fontFamilyFallback: AppFonts.fallback,
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: spacing,
      color: color,
    );

    return TextTheme(
      displayLarge: style(
        AppFontSizes.wordmark,
        family: AppFonts.display,
        height: 1.1,
        spacing: 6,
      ),
      headlineLarge: style(AppFontSizes.hero, height: 1.15),
      headlineSmall: style(AppFontSizes.headline, height: 1.2),
      titleLarge: style(AppFontSizes.title, weight: AppFontWeights.bold),
      titleMedium: style(AppFontSizes.title, height: 1.15),
      bodyLarge: style(AppFontSizes.bodyLarge),
      bodyMedium: style(AppFontSizes.body, height: 1.4),
      bodySmall: style(AppFontSizes.small),
      labelLarge: style(AppFontSizes.body, weight: AppFontWeights.bold),
      labelSmall: style(
        AppFontSizes.caption,
        weight: AppFontWeights.bold,
        height: 1.2,
        spacing: 1.5,
      ),
    );
  }
}

extension ScaledTextStyle on TextStyle {
  /// Scales the font size and letter spacing for responsive layouts.
  TextStyle scaled(double factor) => copyWith(
    fontSize: fontSize == null ? null : fontSize! * factor,
    letterSpacing: letterSpacing == null ? null : letterSpacing! * factor,
  );
}
