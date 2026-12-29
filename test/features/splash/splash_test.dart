import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oqas/app/app.dart';
import 'package:oqas/app/router/app_router.dart';
import 'package:oqas/features/audit/presentation/screens/audit_status_screen.dart';
import 'package:oqas/features/auth/domain/entities/user_session.dart';
import 'package:oqas/features/auth/presentation/controllers/session_controller.dart';
import 'package:oqas/features/auth/presentation/screens/login_screen.dart';
import 'package:oqas/features/splash/presentation/screens/splash_screen.dart';

import '../../helpers/test_app.dart';

void main() {
  testWidgets('splash plays, then hands over to login', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: OqasApp()));
    expect(find.byType(SplashScreen), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(LoginScreen), findsNothing);

    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(SplashScreen), findsNothing);
  });

  testWidgets('unknown locations need a session, then offer a way home', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: OqasApp()));
    final container = ProviderScope.containerOf(
      tester.element(find.byType(OqasApp)),
    );
    final router = container.read(appRouterProvider)..go('/nope');
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);

    container
        .read(sessionProvider.notifier)
        .start(const UserSession(username: 'Admin'));
    router.go('/nope');
    await tester.pumpAndSettle();
    expect(find.text(en.pageNotFound), findsOneWidget);

    await tester.tap(find.text(en.goHome));
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.byType(AuditStatusScreen), findsOneWidget);
  });

  for (final size in const [
    Size(320, 568),
    Size(390, 844),
    Size(640, 320),
    Size(820, 1180),
    Size(2560, 1440),
  ]) {
    testWidgets('splash fits $size', (tester) async {
      tester.setScreen(size);
      await tester.pumpScreen(SplashScreen(onFinished: () {}), textScale: 2);
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(seconds: 1));
        expect(tester.takeException(), isNull);
      }
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('reduced motion skips the animation', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await tester.pumpScreen(SplashScreen(onFinished: () {}));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.hasRunningAnimations, isFalse);
    await tester.pump(const Duration(seconds: 5));
  });
}
