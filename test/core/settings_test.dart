import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oqas/core/localization/app_language.dart';
import 'package:oqas/core/storage/app_preferences.dart';
import 'package:oqas/core/theme/theme_mode_controller.dart';

void main() {
  test('language and theme are remembered', () {
    final preferences = MemoryPreferences();
    ProviderContainer start() {
      final container = ProviderContainer(
        overrides: [appPreferencesProvider.overrideWithValue(preferences)],
      );
      addTearDown(container.dispose);
      return container;
    }

    final first = start();
    expect(first.read(languageProvider), isNull);
    expect(first.read(themeModeProvider), ThemeMode.system);
    first.read(languageProvider.notifier).set(AppLanguage.gujarati);
    first.read(themeModeProvider.notifier).set(ThemeMode.dark);

    final restarted = start();
    expect(restarted.read(languageProvider), AppLanguage.gujarati);
    expect(restarted.read(themeModeProvider), ThemeMode.dark);
  });

  test('every language translates every text', () {
    Set<String> keys(String code) =>
        (jsonDecode(File('lib/l10n/app_$code.arb').readAsStringSync())
                as Map<String, Object?>)
            .keys
            .where((key) => !key.startsWith('@'))
            .toSet();
    for (final language in AppLanguage.values) {
      expect(keys(language.locale.languageCode), keys('en'));
    }
  });
}
