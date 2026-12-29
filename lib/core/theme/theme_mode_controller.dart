import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/app_preferences.dart';

/// App-wide theme mode. Follows the device until the user picks one.
final themeModeProvider = NotifierProvider<ThemeModeController, ThemeMode>(
  ThemeModeController.new,
);

class ThemeModeController extends Notifier<ThemeMode> {
  static const String _key = 'theme';

  @override
  ThemeMode build() =>
      ThemeMode.values.asNameMap()[ref
          .watch(appPreferencesProvider)
          .read(_key)] ??
      ThemeMode.system;

  void set(ThemeMode mode) {
    state = mode;
    ref.read(appPreferencesProvider).write(_key, mode.name);
  }
}
