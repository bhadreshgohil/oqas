import '../domain/audit_record.dart';

/// Source of audit records. Implement this against the real API and return the
/// new class from `auditDataSourceProvider`.
abstract interface class AuditDataSource {
  /// Throws [AuditUnavailableException] when there is no server to ask.
  Future<List<AuditRecord>> fetchAudits();
}

class AuditUnavailableException implements Exception {
  const AuditUnavailableException();
}
