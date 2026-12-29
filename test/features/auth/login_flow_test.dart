import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oqas/core/widgets/widgets.dart';
import 'package:oqas/features/auth/data/datasources/auth_data_source.dart';
import 'package:oqas/features/auth/data/datasources/demo_auth_data_source.dart';
import 'package:oqas/features/auth/presentation/controllers/session_controller.dart';
import 'package:oqas/features/auth/presentation/screens/login_screen.dart';

import '../../helpers/test_app.dart';

void main() {
  final username = find.byType(TextField).first;
  final password = find.byType(TextField).last;
  final signIn = find.byType(FilledButton);

  Future<void> fillAndSubmit(WidgetTester tester) async {
    await tester.enterText(username, ' Admin ');
    await tester.enterText(password, ' secret ');
    await tester.tap(signIn);
    await tester.pump();
  }

  testWidgets('requires both fields, then clears errors on edit', (
    tester,
  ) async {
    tester.setScreen(const Size(390, 844));
    final auth = FakeAuthDataSource((user, _) async => user);
    await tester.pumpScreen(const LoginScreen(), auth: auth);

    await tester.tap(signIn);
    await tester.pumpAndSettle();
    expect(find.text(en.usernameRequired), findsOneWidget);
    expect(find.text(en.passwordRequired), findsOneWidget);
    expect(auth.calls, 0);

    await tester.enterText(username, 'Admin');
    await tester.pumpAndSettle();
    expect(find.text(en.usernameRequired), findsNothing);
  });

  testWidgets('shows progress, blocks a second tap and starts a session', (
    tester,
  ) async {
    tester.setScreen(const Size(1920, 912));
    final reply = Completer<String>();
    final received = <String>[];
    final auth = FakeAuthDataSource((user, pass) {
      received.addAll([user, pass]);
      return reply.future;
    });
    await tester.pumpScreen(const LoginScreen(), auth: auth);
    await fillAndSubmit(tester);

    expect(find.byType(AppLoader), findsOneWidget);
    await tester.tap(signIn, warnIfMissed: false);
    expect(auth.calls, 1);
    expect(received, ['Admin', ' secret ']);

    final session = ProviderScope.containerOf(
      tester.element(find.byType(LoginScreen)),
    );
    expect(session.read(sessionProvider), isNull);
    reply.complete('Admin');
    await tester.pumpAndSettle();
    expect(session.read(sessionProvider)?.username, 'Admin');
  });

  final failures = <String, (AuthDataSource, String)>{
    'wrong credentials': (
      FakeAuthDataSource((_, _) => throw const InvalidCredentialsException()),
      en.invalidCredentials,
    ),
    'no server': (const UnavailableAuthDataSource(), en.signInUnavailable),
    'unexpected error': (
      FakeAuthDataSource((_, _) => throw const FormatException()),
      en.unexpectedError,
    ),
  };
  for (final MapEntry(key: name, value: (source, message))
      in failures.entries) {
    testWidgets('reports $name inline', (tester) async {
      tester.setScreen(const Size(390, 844));
      await tester.pumpScreen(const LoginScreen(), auth: source);
      await fillAndSubmit(tester);
      await tester.pumpAndSettle();

      expect(find.text(message), findsOneWidget);
      expect(find.text(en.signIn), findsOneWidget);
    });
  }

  testWidgets('toggles password visibility', (tester) async {
    await tester.pumpScreen(const LoginScreen());
    expect(tester.widget<TextField>(password).obscureText, isTrue);
    await tester.tap(find.byTooltip(en.showPassword));
    await tester.pump();
    expect(tester.widget<TextField>(password).obscureText, isFalse);
  });

  for (final (size, type) in [
    (const Size(390, 844), BottomSheet),
    (const Size(1366, 768), AlertDialog),
  ]) {
    testWidgets('forgot password opens a $type at $size', (tester) async {
      tester.setScreen(size);
      await tester.pumpScreen(const LoginScreen());
      await tester.tap(find.text(en.forgotPassword));
      await tester.pumpAndSettle();
      expect(find.byType(type), findsOneWidget);
      expect(find.text(en.forgotPasswordHelp), findsOneWidget);
    });
  }
}
