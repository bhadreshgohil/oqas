import 'package:flutter/foundation.dart';

import '../../../core/utils/app_dates.dart';
import '../../../core/utils/search_text.dart';
import '../../../core/utils/sort_state.dart';
import 'audit_record.dart';

enum AuditColumn { date, product, line, checklist, shift, status, frequency }

/// Filters and sorting for the audit list.
@immutable
class AuditQuery {
  const AuditQuery({
    this.date,
    this.line = '',
    this.checklist = '',
    this.status,
    this.sort = const SortState(),
  });

  final DateTime? date;
  final String line;
  final String checklist;
  final AuditStatus? status;
  final SortState<AuditColumn> sort;

  int get activeFilters => [
    date != null,
    line.trim().isNotEmpty,
    checklist.trim().isNotEmpty,
    status != null,
  ].where((active) => active).length;

  /// Nullable fields take a function so they can be reset to null.
  AuditQuery copyWith({
    DateTime? Function()? date,
    String? line,
    String? checklist,
    AuditStatus? Function()? status,
    SortState<AuditColumn>? sort,
  }) => AuditQuery(
    date: date == null ? this.date : date(),
    line: line ?? this.line,
    checklist: checklist ?? this.checklist,
    status: status == null ? this.status : status(),
    sort: sort ?? this.sort,
  );

  AuditResult applyTo(List<AuditRecord> records) {
    final beforeStatus = records
        .where(
          (r) =>
              (date == null || AppDates.sameDay(r.date, date!)) &&
              SearchText.contains(r.lineName, line) &&
              SearchText.contains(r.checklistName, checklist),
        )
        .toList();
    final matches = status == null
        ? beforeStatus
        : beforeStatus.where((r) => r.status == status).toList();
    return AuditResult(
      items: sort.apply(matches, _compare),
      total: records.length,
      statusCounts: {
        for (final s in AuditStatus.values)
          s: beforeStatus.where((r) => r.status == s).length,
      },
    );
  }

  static int _compare(AuditRecord a, AuditRecord b, AuditColumn column) =>
      switch (column) {
        AuditColumn.date => a.date.compareTo(b.date),
        AuditColumn.product => a.productName.compareTo(b.productName),
        AuditColumn.line => a.lineName.compareTo(b.lineName),
        AuditColumn.checklist => a.checklistName.compareTo(b.checklistName),
        AuditColumn.shift => a.shift.compareTo(b.shift),
        AuditColumn.status => a.status.index.compareTo(b.status.index),
        AuditColumn.frequency => a.frequency.index.compareTo(b.frequency.index),
      };
}

@immutable
class AuditResult {
  const AuditResult({
    required this.items,
    required this.total,
    required this.statusCounts,
  });

  final List<AuditRecord> items;

  /// Number of records before filtering.
  final int total;

  /// Matches per status, ignoring the status filter itself.
  final Map<AuditStatus, int> statusCounts;

  int get allStatuses => statusCounts.values.fold(0, (a, b) => a + b);
}
