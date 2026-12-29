import '../../../../core/error/result.dart';
import '../entities/user_session.dart';
import '../repositories/auth_repository.dart';

class SignIn {
  const SignIn(this._repository);

  final AuthRepository _repository;

  /// The username is trimmed; the password is passed on exactly as typed.
  Future<Result<UserSession>> call({
    required String username,
    required String password,
  }) => _repository.signIn(username: username.trim(), password: password);
}
