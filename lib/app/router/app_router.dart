import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/localization/l10n.dart';
import '../../core/widgets/widgets.dart';
import '../../features/audit/presentation/screens/audit_status_screen.dart';
import '../../features/auth/presentation/controllers/session_controller.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/inspection/presentation/screens/checkpoint_screen.dart';
import '../../features/inspection/presentation/screens/inspection_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../shell/app_shell.dart';
import 'app_page.dart';
import 'app_routes.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.splash,
    redirect: (context, state) {
      final signedIn = ref.read(sessionProvider) != null;
      return switch (state.matchedLocation) {
        AppRoutes.splash => null,
        AppRoutes.login => signedIn ? AppRoutes.home : null,
        _ => signedIn ? null : AppRoutes.login,
      };
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        pageBuilder: (context, state) => AppPage<void>(
          state: state,
          child: SplashScreen(onFinished: () => context.go(AppRoutes.login)),
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        pageBuilder: (context, state) =>
            AppPage<void>(state: state, child: const LoginScreen()),
      ),
      // Signed-in pages share the header, navigation and footer.
      ShellRoute(
        pageBuilder: (context, state, child) => AppPage<void>(
          state: state,
          child: AppShell(location: state.matchedLocation, child: child),
        ),
        routes: [
          GoRoute(
            path: AppRoutes.auditStatus,
            pageBuilder: (context, state) => NoTransitionPage(
              child: AuditStatusScreen(
                onOpenAudit: (audit) =>
                    context.go(AppRoutes.inspection(audit.id)),
              ),
            ),
            routes: [
              GoRoute(
                path: AppRoutes.inspectionPath,
                redirect: (context, state) =>
                    _auditId(state) == null ? AppRoutes.auditStatus : null,
                pageBuilder: (context, state) => AppPage<void>(
                  state: state,
                  child: InspectionScreen(
                    auditId: _auditId(state)!,
                    onBack: () => context.go(AppRoutes.auditStatus),
                    onStart: () =>
                        context.go(AppRoutes.checkpoint(_auditId(state)!)),
                  ),
                ),
                routes: [
                  GoRoute(
                    path: AppRoutes.checkpointPath,
                    pageBuilder: (context, state) => AppPage<void>(
                      state: state,
                      child: CheckpointScreen(
                        auditId: _auditId(state)!,
                        onExit: () =>
                            context.go(AppRoutes.inspection(_auditId(state)!)),
                        onHome: () => context.go(AppRoutes.home),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: AppErrorView(
        title: context.l10n.pageNotFound,
        message: context.l10n.pageNotFoundHelp,
        actionLabel: context.l10n.goHome,
        onAction: () => context.go(AppRoutes.home),
      ),
    ),
  );
  ref
    ..listen(sessionProvider, (_, _) => router.refresh())
    ..onDispose(router.dispose);
  return router;
});

int? _auditId(GoRouterState state) =>
    int.tryParse(state.pathParameters['auditId'] ?? '');
