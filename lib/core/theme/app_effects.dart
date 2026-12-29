import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppShadows {
  static const List<BoxShadow> card = [
    BoxShadow(color: Color(0x12000000), blurRadius: 14, offset: Offset(0, 4)),
  ];

  static const List<BoxShadow> floating = [
    BoxShadow(color: Color(0x59000000), blurRadius: 40, offset: Offset(0, 14)),
  ];
}

abstract final class AppGradients {
  static const LinearGradient brand = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.brandRed, AppColors.brandRedDeep],
  );

  static const RadialGradient splash = RadialGradient(
    center: Alignment(0, -0.15),
    radius: 1.1,
    colors: [Color(0xFF232A36), Color(0xFF151A22), AppColors.night],
    stops: [0, 0.5, 1],
  );
}

abstract final class AppMotion {
  static const Duration fast = Duration(milliseconds: 180);
  static const Duration medium = Duration(milliseconds: 320);
  static const Duration reveal = Duration(milliseconds: 420);
  static const Duration count = Duration(milliseconds: 900);
  static const Duration shimmer = Duration(milliseconds: 1400);
  static const Duration page = Duration(milliseconds: 700);
  static const Duration splashIntro = Duration(milliseconds: 2600);
  static const Duration splashReduced = Duration(milliseconds: 900);
  static const Duration splashAmbient = Duration(seconds: 9);

  static const Curve enter = Curves.easeOutCubic;
  static const Curve emphasized = Curves.easeOutBack;
}
