import 'package:flutter/foundation.dart';

@immutable
class UserSession {
  const UserSession({required this.username});

  final String username;
}
