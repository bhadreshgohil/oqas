import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oqas/core/theme/app_typography.dart';

/// Loads the bundled fonts so layout tests measure real text instead of the
/// square placeholder glyphs Flutter uses by default.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  const fonts = {
    AppFonts.body: ['Arimo-Regular', 'Arimo-Bold'],
    AppFonts.display: ['ArchivoBlack-Regular'],
    'NotoSansDevanagari': [
      'NotoSansDevanagari-Regular',
      'NotoSansDevanagari-Bold',
    ],
    'NotoSansGujarati': ['NotoSansGujarati-Regular', 'NotoSansGujarati-Bold'],
  };
  for (final MapEntry(key: family, value: files) in fonts.entries) {
    final loader = FontLoader(family);
    for (final file in files) {
      loader.addFont(rootBundle.load('assets/fonts/$file.ttf'));
    }
    await loader.load();
  }
  await testMain();
}
