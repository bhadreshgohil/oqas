import 'package:flutter/widgets.dart';

import '../../l10n/generated/app_localizations.dart';

export '../../l10n/generated/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// Letter spacing for Latin labels. Hindi and Gujarati letters join up, so
  /// spacing them out would break words apart.
  double tracking(double spacing) =>
      switch (Localizations.localeOf(this).languageCode) {
        'hi' || 'gu' => 0,
        _ => spacing,
      };
}
