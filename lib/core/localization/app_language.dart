import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/app_preferences.dart';

/// Languages the user can pick. To add one, add its `.arb` file in `lib/l10n`
/// and an entry here.
enum AppLanguage {
  english(Locale('en'), 'English', 'EN'),
  hindi(Locale('hi'), 'हिन्दी', 'हि'),
  gujarati(Locale('gu'), 'ગુજરાતી', 'ગુ');

  const AppLanguage(this.locale, this.nativeName, this.shortName);

  final Locale locale;
  final String nativeName;
  final String shortName;

  static AppLanguage? fromCode(String? code) => values
      .where((language) => language.locale.languageCode == code)
      .firstOrNull;

  static AppLanguage of(BuildContext context) =>
      fromCode(Localizations.localeOf(context).languageCode) ?? english;
}

/// The chosen language, or null to follow the device.
final languageProvider = NotifierProvider<LanguageController, AppLanguage?>(
  LanguageController.new,
);

class LanguageController extends Notifier<AppLanguage?> {
  static const String _key = 'language';

  @override
  AppLanguage? build() =>
      AppLanguage.fromCode(ref.watch(appPreferencesProvider).read(_key));

  void set(AppLanguage language) {
    state = language;
    ref.read(appPreferencesProvider).write(_key, language.locale.languageCode);
  }
}
