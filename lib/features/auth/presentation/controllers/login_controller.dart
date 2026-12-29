import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../auth_providers.dart';
import 'session_controller.dart';

sealed class LoginState {
  const LoginState();
}

final class LoginIdle extends LoginState {
  const LoginIdle();
}

final class LoginSubmitting extends LoginState {
  const LoginSubmitting();
}

final class LoginSucceeded extends LoginState {
  const LoginSucceeded();
}

final class LoginFailed extends LoginState {
  const LoginFailed(this.failure);
  final Failure failure;
}

final loginControllerProvider =
    NotifierProvider.autoDispose<LoginController, LoginState>(
      LoginController.new,
    );

class LoginController extends Notifier<LoginState> {
  @override
  LoginState build() => const LoginIdle();

  Future<void> signIn({
    required String username,
    required String password,
  }) async {
    if (state is LoginSubmitting) return;
    state = const LoginSubmitting();

    final result = await ref.read(signInProvider)(
      username: username,
      password: password,
    );
    if (!ref.mounted) return;

    switch (result) {
      case Ok(:final value):
        state = const LoginSucceeded();
        // The router reacts to the session and opens the app.
        ref.read(sessionProvider.notifier).start(value);
      case Err(:final failure):
        state = LoginFailed(failure);
    }
  }
}
