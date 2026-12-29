import '../error/failure.dart';
import 'l10n.dart';

/// Turns an error into text the user can act on.
String failureMessage(AppLocalizations l10n, Object? error) => switch (error) {
  InvalidCredentialsFailure() => l10n.invalidCredentials,
  SignInUnavailableFailure() => l10n.signInUnavailable,
  DataUnavailableFailure() => l10n.dataUnavailable,
  _ => l10n.unexpectedError,
};
