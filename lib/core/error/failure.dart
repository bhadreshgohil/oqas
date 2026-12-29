/// Expected errors that the UI knows how to show; see `failureMessage`.
sealed class Failure implements Exception {
  const Failure();
}

final class InvalidCredentialsFailure extends Failure {
  const InvalidCredentialsFailure();
}

final class SignInUnavailableFailure extends Failure {
  const SignInUnavailableFailure();
}

final class DataUnavailableFailure extends Failure {
  const DataUnavailableFailure();
}

final class UnexpectedFailure extends Failure {
  const UnexpectedFailure();
}
