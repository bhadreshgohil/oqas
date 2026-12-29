import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/datasources/auth_data_source.dart';
import 'data/datasources/demo_auth_data_source.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/usecases/sign_in.dart';

/// Swap in the real API here. Until then debug and profile builds accept any
/// credentials, and release builds refuse to sign anyone in.
final authDataSourceProvider = Provider<AuthDataSource>(
  (ref) => kReleaseMode
      ? const UnavailableAuthDataSource()
      : const DemoAuthDataSource(),
);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(ref.watch(authDataSourceProvider)),
);

final signInProvider = Provider<SignIn>(
  (ref) => SignIn(ref.watch(authRepositoryProvider)),
);
