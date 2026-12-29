import 'auth_data_source.dart';

/// Accepts any credentials so the flow can be tried without a server.
/// Never used in release builds; see `authDataSourceProvider`.
class DemoAuthDataSource implements AuthDataSource {
  const DemoAuthDataSource();

  static const Duration _latency = Duration(milliseconds: 1200);

  @override
  Future<String> signIn({
    required String username,
    required String password,
  }) async {
    await Future<void>.delayed(_latency);
    return username;
  }
}

/// Rejects every attempt until a real data source is connected.
class UnavailableAuthDataSource implements AuthDataSource {
  const UnavailableAuthDataSource();

  @override
  Future<String> signIn({
    required String username,
    required String password,
  }) async => throw const AuthUnavailableException();
}
