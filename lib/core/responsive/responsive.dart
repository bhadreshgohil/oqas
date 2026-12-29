import 'package:flutter/widgets.dart';

enum ScreenSize { compact, medium, expanded }

abstract final class Breakpoints {
  /// Tablets and up.
  static const double medium = 600;

  /// Landscape tablets, laptops and desktops.
  static const double expanded = 900;

  /// Below this height a landscape layout has to be condensed.
  static const double shortHeight = 480;

  static ScreenSize of(double width) => switch (width) {
    < medium => ScreenSize.compact,
    < expanded => ScreenSize.medium,
    _ => ScreenSize.expanded,
  };
}

extension ResponsiveContext on BuildContext {
  ScreenSize get screenSize => Breakpoints.of(MediaQuery.sizeOf(this).width);

  /// Space at the left and right of page content.
  double get gutter => responsive(compact: 12, medium: 24, expanded: 40);

  /// Picks a value for the current screen size, falling back to the next
  /// smaller size when one is not given.
  T responsive<T>({required T compact, T? medium, T? expanded}) =>
      switch (screenSize) {
        ScreenSize.compact => compact,
        ScreenSize.medium => medium ?? compact,
        ScreenSize.expanded => expanded ?? medium ?? compact,
      };
}
