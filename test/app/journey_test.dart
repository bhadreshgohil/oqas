import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oqas/app/app.dart';
import 'package:oqas/app/router/app_router.dart';
import 'package:oqas/app/router/app_routes.dart';
import 'package:oqas/core/localization/app_language.dart';
import 'package:oqas/core/localization/l10n.dart';
import 'package:oqas/features/audit/presentation/screens/audit_status_screen.dart';
import 'package:oqas/features/auth/domain/entities/user_session.dart';
import 'package:oqas/features/auth/presentation/controllers/session_controller.dart';
import 'package:oqas/features/auth/presentation/screens/login_screen.dart';
import 'package:oqas/features/inspection/presentation/screens/checkpoint_screen.dart';
import 'package:oqas/features/inspection/presentation/screens/inspection_screen.dart';

import '../helpers/test_app.dart';

void main() {
  /// Starts the app past the splash screen, at [location].
  Future<void> startAt(WidgetTester tester, String location) async {
    await tester.pumpWidget(const ProviderScope(child: OqasApp()));
    final container = ProviderScope.containerOf(
      tester.element(find.byType(OqasApp)),
    );
    container
        .read(sessionProvider.notifier)
        .start(const UserSession(username: 'Admin'));
    container.read(appRouterProvider).go(location);
    // Let the splash page leave before its own timer moves on.
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  }

  testWidgets('sign in, open an inspection, go back, sign out', (tester) async {
    tester.setScreen(const Size(1366, 900));
    await tester.pumpWidget(const ProviderScope(child: OqasApp()));
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Admin');
    await tester.enterText(find.byType(TextField).last, 'secret');
    await tester.tap(find.text(en.signIn));
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsNothing);
    expect(find.text('Admin'), findsOneWidget);
    expect(find.text(en.recordCount(77)), findsOneWidget);

    // A filter must survive the trip to an inspection and back.
    await tester.enterText(find.byType(TextField).at(1), 'pl2');
    await tester.pumpAndSettle();
    expect(find.text(en.filteredCount(21, 77)), findsOneWidget);
    tester.testTextInput.closeConnection();
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byTooltip(en.openInspection).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(en.openInspection).first);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.byType(InspectionScreen), findsOneWidget);
    expect(find.text(en.recordCount(33)), findsOneWidget);

    await tester.tap(find.byTooltip(en.goBack));
    await tester.pumpAndSettle();
    expect(find.byType(InspectionScreen), findsNothing);
    expect(find.text('PL2'), findsWidgets);
    expect(find.text('L01'), findsNothing);

    await tester.tap(find.byTooltip(en.accountMenu));
    await tester.pumpAndSettle();
    await tester.tap(find.text(en.signOut));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(AuditStatusScreen), findsNothing);
  });

  for (final size in const [Size(390, 844), Size(844, 390), Size(1366, 900)]) {
    testWidgets('header switches theme and language at $size', (tester) async {
      tester.setScreen(size);
      await startAt(tester, AppRoutes.inspection(1));
      Brightness brightness() =>
          Theme.of(tester.element(find.byType(InspectionScreen))).brightness;

      expect(brightness(), Brightness.light);
      await tester.tap(find.byTooltip(en.useDarkTheme));
      await tester.pumpAndSettle();
      expect(brightness(), Brightness.dark);

      var current = en;
      for (final language in [
        AppLanguage.hindi,
        AppLanguage.gujarati,
        AppLanguage.english,
      ]) {
        await tester.tap(find.byTooltip(current.language));
        await tester.pumpAndSettle();
        await tester.tap(find.text(language.nativeName));
        await tester.pumpAndSettle();
        current = lookupAppLocalizations(language.locale);
        expect(find.text(current.lineInspectionDetails), findsOneWidget);
        expect(find.text(current.startInspection), findsOneWidget);
      }
    });
  }

  testWidgets('language can be changed before signing in', (tester) async {
    tester.setScreen(const Size(390, 844));
    await tester.pumpWidget(const ProviderScope(child: OqasApp()));
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(en.language));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppLanguage.hindi.nativeName));
    await tester.pumpAndSettle();
    final hindi = lookupAppLocalizations(AppLanguage.hindi.locale);
    expect(find.text(hindi.signIn), findsOneWidget);
  });

  testWidgets('start, answer, hold, resume, then abort an inspection', (
    tester,
  ) async {
    tester.setScreen(const Size(1600, 1500));
    await startAt(tester, AppRoutes.inspection(1));
    Future<void> tap(Finder finder) async {
      await tester.tap(finder);
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
    }

    await tap(find.text(en.startInspection));
    expect(find.byType(CheckpointScreen), findsOneWidget);
    expect(find.text(en.positionOf(1, 33)), findsOneWidget);
    await tap(find.text(en.decisionNa));
    expect(find.text(en.positionOf(2, 33)), findsOneWidget);

    await tap(find.text(en.onHold));
    expect(find.byType(CheckpointScreen), findsNothing);
    expect(find.text(en.onHold), findsOneWidget);
    await tap(find.text('${en.resumeInspection} (1/33)'));
    expect(find.text(en.positionOf(2, 33)), findsOneWidget);

    await tap(find.text(en.abort));
    await tap(find.text(en.keepInspecting));
    expect(find.byType(CheckpointScreen), findsOneWidget);
    await tap(find.text(en.abort));
    await tap(find.text(en.abort).last);
    expect(find.text(en.startInspection), findsOneWidget);
  });

  testWidgets('a broken inspection link falls back to the list', (
    tester,
  ) async {
    tester.setScreen(const Size(1366, 900));
    await startAt(tester, '/audit-status/abc/inspection');
    expect(find.byType(AuditStatusScreen), findsOneWidget);
    expect(find.byType(InspectionScreen), findsNothing);
  });

  testWidgets('audit pages need a session', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: OqasApp()));
    final router = ProviderScope.containerOf(
      tester.element(find.byType(OqasApp)),
    ).read(appRouterProvider);
    for (final location in [
      AppRoutes.auditStatus,
      AppRoutes.inspection(1),
      AppRoutes.checkpoint(1),
    ]) {
      router.go(location);
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
    }
    await tester.pump(const Duration(seconds: 5));
  });
}
