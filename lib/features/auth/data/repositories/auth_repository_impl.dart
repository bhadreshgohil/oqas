import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/user_session.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._dataSource);

  final AuthDataSource _dataSource;

  @override
  Future<Result<UserSession>> signIn({
    required String username,
    required String password,
  }) async {
    try {
      final name = await _dataSource.signIn(
        username: username,
        password: password,
      );
      return Ok(UserSession(username: name));
    } on AuthException catch (e) {
      return Err(switch (e) {
        InvalidCredentialsException() => const InvalidCredentialsFailure(),
        AuthUnavailableException() => const SignInUnavailableFailure(),
      });
    } on Exception {
      return const Err(UnexpectedFailure());
    }
  }
}
