import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../../../core/responsive/responsive.dart';

enum LoginLayout {
  /// Brand panel beside the form: desktops, web and landscape tablets.
  wide,

  /// Condensed side-by-side panels for landscape phones.
  wideShort,

  /// Brand panel above the form: phones and portrait tablets.
  stacked,
}

/// Every size on the login screen, derived from the space available.
///
/// The wide layout is drawn at the size of the 1920x912 design reference and
/// scaled as one unit, so its proportions hold on any monitor.
@immutable
class LoginMetrics {
  const LoginMetrics._({
    required this.layout,
    required this.scale,
    required this.cardWidth,
    required this.cardMinHeight,
    required this.margin,
    required this.panelPadding,
    required this.titleSize,
    required this.headerSize,
    required this.taglineSize,
    required this.featureSize,
    required this.featureGap,
    required this.inputFontSize,
    required this.buttonFontSize,
    required this.linkSize,
    required this.footerSize,
    required this.logoHeight,
    required this.logoGap,
    required this.controlHeight,
    required this.fieldGap,
    required this.sectionGap,
    required this.blockGap,
    required this.showFeatures,
  });

  /// [size] is the screen without system insets. The keyboard is left out on
  /// purpose, so the layout does not jump when it opens.
  factory LoginMetrics.of(Size size) {
    final landscape = size.width > size.height;
    if (landscape && size.height < Breakpoints.shortHeight) {
      return LoginMetrics._wideShort(size);
    }
    if (size.width >= Breakpoints.expanded) return LoginMetrics._wide(size);
    return LoginMetrics._stacked(size);
  }

  factory LoginMetrics._wide(Size size) {
    const reference = Size(1920, 912);
    const card = Size(1062, 564);
    const margin = 24.0;
    // Grow with the photo on large monitors, shrink to fit short windows.
    final cover = math.max(
      size.width / reference.width,
      size.height / reference.height,
    );
    final fit = math.min(
      (size.height - margin * 2) / card.height,
      (size.width - margin * 2) / (card.width * 0.8),
    );
    final s = math.min(cover.clamp(1.0, 1.6), fit).clamp(0.72, 1.6);
    return LoginMetrics._(
      layout: LoginLayout.wide,
      scale: s,
      cardWidth: math.min(card.width * s, size.width - margin * 2),
      cardMinHeight: card.height * s,
      margin: margin,
      panelPadding: EdgeInsets.symmetric(horizontal: 50 * s, vertical: 36 * s),
      titleSize: 36 * s,
      headerSize: 26 * s,
      taglineSize: 20 * s,
      featureSize: 18 * s,
      featureGap: 19 * s,
      inputFontSize: math.max(16 * s, 14),
      buttonFontSize: 20 * s,
      linkSize: math.max(16.5 * s, 13),
      footerSize: math.max(15 * s, 12),
      logoHeight: 60 * s,
      logoGap: 60 * s,
      controlHeight: 65 * s,
      fieldGap: 25 * s,
      sectionGap: 37 * s,
      blockGap: 46 * s,
      showFeatures: true,
    );
  }

  factory LoginMetrics._wideShort(Size size) {
    const margin = 12.0;
    return LoginMetrics._(
      layout: LoginLayout.wideShort,
      scale: 0.8,
      cardWidth: math.min(760, size.width - margin * 2),
      cardMinHeight: 0,
      margin: margin,
      panelPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
      titleSize: 26,
      headerSize: 19,
      taglineSize: 15,
      featureSize: 14,
      featureGap: 6,
      inputFontSize: 16,
      buttonFontSize: 16,
      linkSize: 14,
      footerSize: 12,
      logoHeight: 34,
      logoGap: 16,
      controlHeight: 46,
      fieldGap: 10,
      sectionGap: 14,
      blockGap: 14,
      showFeatures: size.height >= 340,
    );
  }

  factory LoginMetrics._stacked(Size size) {
    final tablet = size.width >= Breakpoints.medium && size.height >= 900;
    const margin = 16.0;
    return LoginMetrics._(
      layout: LoginLayout.stacked,
      scale: tablet ? 1 : 0.85,
      cardWidth: math.min(tablet ? 580 : 460, size.width - margin * 2),
      cardMinHeight: 0,
      margin: margin,
      panelPadding: tablet
          ? const EdgeInsets.symmetric(horizontal: 48, vertical: 40)
          : const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
      titleSize: tablet ? 36 : 29,
      headerSize: tablet ? 26 : 21,
      taglineSize: tablet ? 20 : 16,
      featureSize: tablet ? 18 : 15,
      featureGap: tablet ? 16 : 7,
      inputFontSize: 16,
      buttonFontSize: tablet ? 20 : 18,
      linkSize: tablet ? 16 : 15,
      footerSize: 13,
      logoHeight: tablet ? 58 : 44,
      logoGap: tablet ? 32 : 22,
      controlHeight: tablet ? 62 : 54,
      fieldGap: tablet ? 20 : 14,
      sectionGap: tablet ? 28 : 20,
      blockGap: tablet ? 32 : 20,
      showFeatures: size.height >= 730,
    );
  }

  final LoginLayout layout;

  /// Scale for small shared elements such as the badge and icons.
  final double scale;
  final double cardWidth;
  final double cardMinHeight;
  final double margin;
  final EdgeInsets panelPadding;

  final double titleSize;
  final double headerSize;
  final double taglineSize;
  final double featureSize;
  final double featureGap;
  final double inputFontSize;
  final double buttonFontSize;
  final double linkSize;
  final double footerSize;

  final double logoHeight;
  final double logoGap;
  final double controlHeight;
  final double fieldGap;
  final double sectionGap;
  final double blockGap;
  final bool showFeatures;

  bool get isStacked => layout == LoginLayout.stacked;
}
