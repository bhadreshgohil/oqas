import 'package:flutter/painting.dart';

/// Raw brand palette. Widgets should read colours from the theme
/// (`ColorScheme` or `AppPalette`) instead of using these directly.
abstract final class AppColors {
  static const Color brandRed = Color(0xFFFF3B3B);
  static const Color brandRedDeep = Color(0xFFB3122B);

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  static const Color ink = Color(0xFF14181F);
  static const Color night = Color(0xFF0E1116);
  static const Color nightRaised = Color(0xFF1A1F28);
  static const Color nightField = Color(0xFF232936);

  static const Color crimson = Color(0xFFC40030);
  static const Color crimsonBright = Color(0xFFE5315A);
  static const Color navy = Color(0xFF1E293B);
  static const Color navyDeep = Color(0xFF151B26);
  static const Color nightMuted = Color(0xFF1E2430);

  static const Color mist = Color(0xFFF8FAFC);
  static const Color cloud = Color(0xFFF1F5F9);
  static const Color fieldBlue = Color(0xFFEAF2FE);
  static const Color slate = Color(0xFF5A6474);
  static const Color slateLight = Color(0xFFA9B3C3);
  static const Color line = Color(0xFFE2E8F0);
  static const Color lineDark = Color(0xFF343C4A);

  static const Color errorLight = Color(0xFFB3261E);
  static const Color errorDark = Color(0xFFFFB4AB);
  static const Color errorOnGlass = Color(0xFFFFD6D2);
  static const Color amber = Color(0xFFF2B179);

  static const Color amberDeep = Color(0xFFA84A08);
  static const Color amberSoft = Color(0xFFFBBF24);
  static const Color greenDeep = Color(0xFF047857);
  static const Color greenSoft = Color(0xFF4ADE9F);
  static const Color blueDeep = Color(0xFF1D4ED8);
  static const Color blueSoft = Color(0xFF93B9FF);
  static const Color violetDeep = Color(0xFF7030D0);
  static const Color violetSoft = Color(0xFFC9A9FF);
}
