import '../domain/inspection_item.dart';
import '../domain/inspection_progress.dart';

/// Source of checklists and their results. Implement this against the real API
/// and return the new class from `inspectionDataSourceProvider`.
///
/// Methods throw [InspectionUnavailableException] when there is no server to
/// ask.
abstract interface class InspectionDataSource {
  Future<List<InspectionItem>> fetchItems(int auditId);

  Future<InspectionProgress> fetchProgress(int auditId);

  /// Stores or replaces the result of one checkpoint and ends any hold.
  Future<void> saveResult(int auditId, int itemId, CheckResult result);

  Future<void> hold(int auditId);

  /// Deletes every result of the inspection.
  Future<void> abort(int auditId);
}

class InspectionUnavailableException implements Exception {
  const InspectionUnavailableException();
}
