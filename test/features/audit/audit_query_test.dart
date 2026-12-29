import 'package:flutter_test/flutter_test.dart';
import 'package:oqas/core/utils/sort_state.dart';
import 'package:oqas/features/audit/data/demo_audit_data_source.dart';
import 'package:oqas/features/audit/domain/audit_query.dart';
import 'package:oqas/features/audit/domain/audit_record.dart';

import '../../helpers/test_app.dart';

void main() {
  final records = [
    testAudit(1, line: 'L02', status: AuditStatus.pending),
    testAudit(2, line: 'PL2', checklist: 'ESD Audit'),
    testAudit(3, line: 'PL1', status: AuditStatus.cmWaiting),
    testAudit(4, line: 'PL2'),
  ];
  List<int> ids(AuditQuery q) =>
      q.applyTo(records).items.map((r) => r.id).toList();
  List<int> sorted(AuditColumn column, {bool ascending = true}) => ids(
    AuditQuery(
      sort: SortState(column: column, ascending: ascending),
    ),
  );

  test('filters combine and ignore case, spaces and punctuation', () {
    expect(ids(const AuditQuery(line: 'pl')), [2, 3, 4]);
    expect(ids(const AuditQuery(line: 'PL-2 ')), [2, 4]);
    expect(ids(const AuditQuery(status: AuditStatus.inProgress)), [2, 4]);
    expect(ids(const AuditQuery(line: 'pl2', checklist: 'esd')), [2]);
    expect(ids(AuditQuery(date: DateTime(2026, 12, 25, 9))), [3]);
    expect(ids(const AuditQuery(line: 'zzz')), isEmpty);
  });

  test('sorts both ways and keeps equal rows in order', () {
    expect(sorted(AuditColumn.line), [1, 3, 2, 4]);
    expect(sorted(AuditColumn.line, ascending: false), [2, 4, 3, 1]);
    expect(sorted(AuditColumn.date), [4, 3, 2, 1]);
  });

  test('a column cycles through ascending, descending and unsorted', () {
    const none = SortState<AuditColumn>();
    final up = none.toggled(AuditColumn.line);
    final down = up.toggled(AuditColumn.line);
    expect((up.column, up.ascending), (AuditColumn.line, true));
    expect((down.column, down.ascending), (AuditColumn.line, false));
    expect(down.toggled(AuditColumn.line), none);
    expect(down.toggled(AuditColumn.date).ascending, isTrue);
  });

  test('status totals ignore the status filter but follow the others', () {
    final result = const AuditQuery(
      line: 'pl',
      status: AuditStatus.pending,
    ).applyTo(records);
    expect(result.items, isEmpty);
    expect(result.total, 4);
    expect(result.statusCounts, {
      AuditStatus.pending: 0,
      AuditStatus.inProgress: 2,
      AuditStatus.cmWaiting: 1,
    });
  });

  test('sample data mirrors the reference page', () async {
    final sample = await const DemoAuditDataSource().fetchAudits();
    final result = const AuditQuery().applyTo(sample);
    expect(result.items, hasLength(77));
    expect(result.statusCounts, {
      AuditStatus.pending: 1,
      AuditStatus.inProgress: 72,
      AuditStatus.cmWaiting: 4,
    });
  });
}
