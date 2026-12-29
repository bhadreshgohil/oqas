/// Every location in the app. Navigate with these, never with raw strings.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String auditStatus = '/audit-status';

  /// Child of [auditStatus]; build locations with [inspection].
  static const String inspectionPath = ':auditId/inspection';
  static String inspection(int auditId) => '$auditStatus/$auditId/inspection';

  /// Child of [inspectionPath]; build locations with [checkpoint].
  static const String checkpointPath = 'checkpoint';
  static String checkpoint(int auditId) =>
      '${inspection(auditId)}/$checkpointPath';

  /// Where users land after signing in.
  static const String home = auditStatus;
}
