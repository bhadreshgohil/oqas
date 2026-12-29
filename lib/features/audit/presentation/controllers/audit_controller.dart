import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/result.dart';
import '../../audit_providers.dart';
import '../../domain/audit_query.dart';
import '../../domain/audit_record.dart';

/// All audits. Invalidate to reload; the old list stays visible meanwhile.
final auditRecordsProvider = FutureProvider.autoDispose<List<AuditRecord>>(
  (ref) async =>
      switch (await ref.watch(auditRepositoryProvider).fetchAudits()) {
        Ok(:final value) => value,
        Err(:final failure) => throw failure,
      },
  // Failures are shown with a retry button instead of retried silently.
  retry: (_, _) => null,
);

/// One audit from the loaded list, or null when it is not there.
final auditByIdProvider = Provider.autoDispose.family<AuditRecord?, int>(
  (ref, id) => ref
      .watch(auditRecordsProvider)
      .value
      ?.where((record) => record.id == id)
      .firstOrNull,
);

final auditQueryProvider =
    NotifierProvider.autoDispose<AuditQueryController, AuditQuery>(
      AuditQueryController.new,
    );

/// Records matching the query, or null until they have loaded.
final auditResultProvider = Provider.autoDispose<AuditResult?>((ref) {
  final records = ref.watch(auditRecordsProvider).value;
  final query = ref.watch(auditQueryProvider);
  return records == null ? null : query.applyTo(records);
});

/// Distinct values offered as search suggestions.
final auditSuggestionsProvider =
    Provider.autoDispose<({List<String> lines, List<String> checklists})>((
      ref,
    ) {
      final records = ref.watch(auditRecordsProvider).value ?? const [];
      List<String> distinct(String Function(AuditRecord) of) =>
          records.map(of).toSet().toList()..sort();
      return (
        lines: distinct((r) => r.lineName),
        checklists: distinct((r) => r.checklistName),
      );
    });

class AuditQueryController extends Notifier<AuditQuery> {
  @override
  AuditQuery build() => const AuditQuery();

  void setDate(DateTime? date) => state = state.copyWith(date: () => date);

  void setLine(String line) => state = state.copyWith(line: line);

  void setChecklist(String checklist) =>
      state = state.copyWith(checklist: checklist);

  void setStatus(AuditStatus? status) =>
      state = state.copyWith(status: () => status);

  void clearFilters() => state = AuditQuery(sort: state.sort);

  void toggleSort(AuditColumn column) =>
      state = state.copyWith(sort: state.sort.toggled(column));
}
