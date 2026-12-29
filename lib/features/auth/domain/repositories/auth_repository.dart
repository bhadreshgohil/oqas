import '../../../../core/error/result.dart';
import '../entities/user_session.dart';

abstract interface class AuthRepository {
  Future<Result<UserSession>> signIn({
    required String username,
    required String password,
  });
}
