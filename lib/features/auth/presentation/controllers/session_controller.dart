import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/user_session.dart';

/// The signed-in user, or null. Held in memory only, so restarting the app or
/// reloading the web page asks for credentials again.
final sessionProvider = NotifierProvider<SessionController, UserSession?>(
  SessionController.new,
);

class SessionController extends Notifier<UserSession?> {
  @override
  UserSession? build() => null;

  void start(UserSession session) => state = session;

  void signOut() => state = null;
}
