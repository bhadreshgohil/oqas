import '../../../core/error/failure.dart';
import '../../../core/error/result.dart';
import '../domain/audit_record.dart';
import '../domain/audit_repository.dart';
import 'audit_data_source.dart';

class AuditRepositoryImpl implements AuditRepository {
  const AuditRepositoryImpl(this._dataSource);

  final AuditDataSource _dataSource;

  @override
  Future<Result<List<AuditRecord>>> fetchAudits() async {
    try {
      return Ok(await _dataSource.fetchAudits());
    } on AuditUnavailableException {
      return const Err(DataUnavailableFailure());
    } on Exception {
      return const Err(UnexpectedFailure());
    }
  }
}
