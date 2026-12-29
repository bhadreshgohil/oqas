import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oqas/core/theme/app_theme.dart';
import 'package:oqas/core/widgets/widgets.dart';
import 'package:oqas/features/auth/presentation/screens/login_screen.dart';

import '../../helpers/test_app.dart';

void main() {
  const screens = {
    'small phone': Size(360, 640),
    'phone': Size(390, 844),
    'large phone': Size(430, 932),
    'phone landscape': Size(844, 390),
    'small phone landscape': Size(640, 360),
    'tablet portrait': Size(820, 1180),
    'tablet landscape': Size(1180, 820),
    'short laptop window': Size(1024, 600),
    'laptop': Size(1366, 768),
    'design reference': Size(1920, 912),
    'QHD monitor': Size(2560, 1440),
  };

  for (final MapEntry(key: name, value: size) in screens.entries) {
    testWidgets('fits a $name without scrolling', (tester) async {
      tester.setScreen(size);
      await tester.pumpScreen(const LoginScreen());

      expect(tester.takeException(), isNull);
      final scroll = tester.state<ScrollableState>(
        find.byType(Scrollable).first,
      );
      expect(scroll.position.maxScrollExtent, 0);
    });

    testWidgets('survives 2x text on a $name', (tester) async {
      tester.setScreen(size);
      await tester.pumpScreen(
        const LoginScreen(),
        textScale: 2,
        theme: AppTheme.dark,
      );
      expect(tester.takeException(), isNull);
    });
  }

  for (final language in ['hi', 'gu']) {
    for (final size in screens.values) {
      testWidgets('fits $size in $language without scrolling', (tester) async {
        tester.setScreen(size);
        await tester.pumpScreen(const LoginScreen(), locale: Locale(language));
        expect(tester.takeException(), isNull);
        final scroll = tester.state<ScrollableState>(
          find.byType(Scrollable).first,
        );
        expect(scroll.position.maxScrollExtent, 0);
      });
    }
  }

  testWidgets('matches the card geometry of the reference', (tester) async {
    tester.setScreen(const Size(1920, 912));
    await tester.pumpScreen(const LoginScreen());

    final card = tester.getRect(find.byType(AppGlassCard));
    expect(card.width, closeTo(1062, 1));
    expect(card.height, closeTo(564, 4));
    final field = tester.getSize(find.byType(AppTextField).first);
    expect(field.width, closeTo(430, 2));
    expect(field.height, closeTo(65, 1));
  });

  testWidgets('typed text survives rotation', (tester) async {
    tester.setScreen(const Size(390, 844));
    await tester.pumpScreen(const LoginScreen());
    await tester.enterText(find.byType(TextField).first, 'inspector');

    tester.view.physicalSize = const Size(844, 390);
    await tester.pump();

    expect(find.text('inspector'), findsOneWidget);
    expect(find.text(en.signIn), findsOneWidget);
  });
}
