import '../../../core/error/result.dart';
import 'audit_record.dart';

abstract interface class AuditRepository {
  Future<Result<List<AuditRecord>>> fetchAudits();
}
