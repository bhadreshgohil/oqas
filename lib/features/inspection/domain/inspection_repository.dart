import '../../../core/error/result.dart';
import 'inspection_item.dart';
import 'inspection_progress.dart';

abstract interface class InspectionRepository {
  Future<Result<List<InspectionItem>>> fetchItems(int auditId);
  Future<Result<InspectionProgress>> fetchProgress(int auditId);
  Future<Result<void>> saveResult(int auditId, int itemId, CheckResult result);
  Future<Result<void>> hold(int auditId);
  Future<Result<void>> abort(int auditId);
}
