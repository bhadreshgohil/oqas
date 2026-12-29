/// Source of truth for credentials. Implement this against the real sign-in
/// API and return the new class from `authDataSourceProvider`.
abstract interface class AuthDataSource {
  /// Returns the signed-in username, or throws an [AuthException].
  Future<String> signIn({required String username, required String password});
}

sealed class AuthException implements Exception {
  const AuthException();
}

final class InvalidCredentialsException extends AuthException {
  const InvalidCredentialsException();
}

final class AuthUnavailableException extends AuthException {
  const AuthUnavailableException();
}
