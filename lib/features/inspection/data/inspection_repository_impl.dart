import '../../../core/error/failure.dart';
import '../../../core/error/result.dart';
import '../domain/inspection_item.dart';
import '../domain/inspection_progress.dart';
import '../domain/inspection_repository.dart';
import 'inspection_data_source.dart';

class InspectionRepositoryImpl implements InspectionRepository {
  const InspectionRepositoryImpl(this._dataSource);

  final InspectionDataSource _dataSource;

  @override
  Future<Result<List<InspectionItem>>> fetchItems(int auditId) =>
      _guard(() => _dataSource.fetchItems(auditId));

  @override
  Future<Result<InspectionProgress>> fetchProgress(int auditId) =>
      _guard(() => _dataSource.fetchProgress(auditId));

  @override
  Future<Result<void>> saveResult(
    int auditId,
    int itemId,
    CheckResult result,
  ) => _guard(() => _dataSource.saveResult(auditId, itemId, result));

  @override
  Future<Result<void>> hold(int auditId) =>
      _guard(() => _dataSource.hold(auditId));

  @override
  Future<Result<void>> abort(int auditId) =>
      _guard(() => _dataSource.abort(auditId));

  Future<Result<T>> _guard<T>(Future<T> Function() request) async {
    try {
      return Ok(await request());
    } on InspectionUnavailableException {
      return const Err(DataUnavailableFailure());
    } on Exception {
      return const Err(UnexpectedFailure());
    }
  }
}
