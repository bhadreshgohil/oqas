import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Semantic colours that Material's [ColorScheme] has no slot for.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.fieldFill,
    required this.fieldText,
    required this.fieldHint,
    required this.divider,
    required this.photoScrim,
    required this.glassStrong,
    required this.glassSoft,
    required this.glassBorder,
    required this.onGlass,
    required this.onGlassMuted,
    required this.onGlassError,
    required this.accentWarm,
    required this.accent,
    required this.navBar,
    required this.onNavBar,
    required this.subtleFill,
    required this.mutedFill,
    required this.statusPending,
    required this.statusProgress,
    required this.statusWaiting,
    required this.statusSuccess,
  });

  static const AppPalette light = AppPalette(
    fieldFill: AppColors.fieldBlue,
    fieldText: AppColors.ink,
    fieldHint: AppColors.slate,
    divider: AppColors.line,
    photoScrim: Color(0x00000000),
    glassStrong: Color(0x2B000000),
    glassSoft: Color(0x14FFFFFF),
    glassBorder: Color(0x59FFFFFF),
    onGlass: AppColors.white,
    onGlassMuted: Color(0xE0FFFFFF),
    onGlassError: AppColors.errorOnGlass,
    accentWarm: AppColors.amber,
    accent: AppColors.crimson,
    navBar: AppColors.navy,
    onNavBar: AppColors.white,
    subtleFill: AppColors.cloud,
    mutedFill: AppColors.mist,
    statusPending: AppColors.amberDeep,
    statusProgress: AppColors.blueDeep,
    statusWaiting: AppColors.violetDeep,
    statusSuccess: AppColors.greenDeep,
  );

  static const AppPalette dark = AppPalette(
    fieldFill: AppColors.nightField,
    fieldText: AppColors.white,
    fieldHint: AppColors.slateLight,
    divider: AppColors.lineDark,
    photoScrim: Color(0x73000000),
    glassStrong: Color(0xA60E1116),
    glassSoft: Color(0x800E1116),
    glassBorder: Color(0x33FFFFFF),
    onGlass: AppColors.white,
    onGlassMuted: Color(0xD9FFFFFF),
    onGlassError: AppColors.errorOnGlass,
    accentWarm: AppColors.amber,
    accent: AppColors.crimsonBright,
    navBar: AppColors.navyDeep,
    onNavBar: AppColors.white,
    subtleFill: AppColors.nightField,
    mutedFill: AppColors.nightMuted,
    statusPending: AppColors.amberSoft,
    statusProgress: AppColors.blueSoft,
    statusWaiting: AppColors.violetSoft,
    statusSuccess: AppColors.greenSoft,
  );

  final Color fieldFill;
  final Color fieldText;
  final Color fieldHint;
  final Color divider;

  /// Tint laid over photographic backgrounds.
  final Color photoScrim;

  /// Frosted-glass panel tints: strong behind copy, soft behind forms.
  final Color glassStrong;
  final Color glassSoft;
  final Color glassBorder;
  final Color onGlass;
  final Color onGlassMuted;
  final Color onGlassError;
  final Color accentWarm;

  /// LG crimson used for icons and selection inside the app.
  final Color accent;

  /// Main navigation bar.
  final Color navBar;
  final Color onNavBar;

  /// Quiet fill for table headers and secondary buttons.
  final Color subtleFill;

  /// Quieter fill for panel headers and footers.
  final Color mutedFill;
  final Color statusPending;
  final Color statusProgress;
  final Color statusWaiting;
  final Color statusSuccess;

  @override
  AppPalette copyWith({
    Color? fieldFill,
    Color? fieldText,
    Color? fieldHint,
    Color? divider,
    Color? photoScrim,
    Color? glassStrong,
    Color? glassSoft,
    Color? glassBorder,
    Color? onGlass,
    Color? onGlassMuted,
    Color? onGlassError,
    Color? accentWarm,
    Color? accent,
    Color? navBar,
    Color? onNavBar,
    Color? subtleFill,
    Color? mutedFill,
    Color? statusPending,
    Color? statusProgress,
    Color? statusWaiting,
    Color? statusSuccess,
  }) => AppPalette(
    fieldFill: fieldFill ?? this.fieldFill,
    fieldText: fieldText ?? this.fieldText,
    fieldHint: fieldHint ?? this.fieldHint,
    divider: divider ?? this.divider,
    photoScrim: photoScrim ?? this.photoScrim,
    glassStrong: glassStrong ?? this.glassStrong,
    glassSoft: glassSoft ?? this.glassSoft,
    glassBorder: glassBorder ?? this.glassBorder,
    onGlass: onGlass ?? this.onGlass,
    onGlassMuted: onGlassMuted ?? this.onGlassMuted,
    onGlassError: onGlassError ?? this.onGlassError,
    accentWarm: accentWarm ?? this.accentWarm,
    accent: accent ?? this.accent,
    navBar: navBar ?? this.navBar,
    onNavBar: onNavBar ?? this.onNavBar,
    subtleFill: subtleFill ?? this.subtleFill,
    mutedFill: mutedFill ?? this.mutedFill,
    statusPending: statusPending ?? this.statusPending,
    statusProgress: statusProgress ?? this.statusProgress,
    statusWaiting: statusWaiting ?? this.statusWaiting,
    statusSuccess: statusSuccess ?? this.statusSuccess,
  );

  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppPalette(
      fieldFill: mix(fieldFill, other.fieldFill),
      fieldText: mix(fieldText, other.fieldText),
      fieldHint: mix(fieldHint, other.fieldHint),
      divider: mix(divider, other.divider),
      photoScrim: mix(photoScrim, other.photoScrim),
      glassStrong: mix(glassStrong, other.glassStrong),
      glassSoft: mix(glassSoft, other.glassSoft),
      glassBorder: mix(glassBorder, other.glassBorder),
      onGlass: mix(onGlass, other.onGlass),
      onGlassMuted: mix(onGlassMuted, other.onGlassMuted),
      onGlassError: mix(onGlassError, other.onGlassError),
      accentWarm: mix(accentWarm, other.accentWarm),
      accent: mix(accent, other.accent),
      navBar: mix(navBar, other.navBar),
      onNavBar: mix(onNavBar, other.onNavBar),
      subtleFill: mix(subtleFill, other.subtleFill),
      mutedFill: mix(mutedFill, other.mutedFill),
      statusPending: mix(statusPending, other.statusPending),
      statusProgress: mix(statusProgress, other.statusProgress),
      statusWaiting: mix(statusWaiting, other.statusWaiting),
      statusSuccess: mix(statusSuccess, other.statusSuccess),
    );
  }
}

extension AppThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => theme.colorScheme;
  TextTheme get text => theme.textTheme;
  AppPalette get palette => theme.extension<AppPalette>()!;
}
