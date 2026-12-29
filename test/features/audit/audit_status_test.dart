import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oqas/app/router/app_routes.dart';
import 'package:oqas/app/shell/app_shell.dart';
import 'package:oqas/core/theme/app_theme.dart';
import 'package:oqas/core/widgets/widgets.dart';
import 'package:oqas/features/audit/domain/audit_query.dart';
import 'package:oqas/features/audit/domain/audit_record.dart';
import 'package:oqas/features/audit/presentation/screens/audit_status_screen.dart';
import 'package:oqas/features/audit/presentation/widgets/audit_card.dart';

import '../../helpers/test_app.dart';

const _desktop = Size(1600, 1400);
const _table = AppSliverTable<AuditRecord, AuditColumn>;

Widget _page([ValueChanged<AuditRecord>? onOpen]) => AppShell(
  location: AppRoutes.auditStatus,
  child: AuditStatusScreen(onOpenAudit: onOpen ?? (_) {}),
);

FakeAuditDataSource _source([int count = 23]) => FakeAuditDataSource([
  for (var i = 1; i <= count; i++)
    testAudit(
      i,
      line: i.isEven ? 'PL2' : 'L01',
      status: i == 1 ? AuditStatus.pending : AuditStatus.inProgress,
    ),
]);

Finder _field(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(AppTextField)),
  matching: find.byType(TextField),
);

void main() {
  for (final (size, layout) in const [
    (Size(320, 568), AppSliverCards),
    (Size(390, 844), AppSliverCards),
    (Size(844, 390), AppSliverCards),
    (Size(820, 1180), AppSliverCards),
    (Size(900, 700), _table),
    (Size(1366, 768), _table),
    (Size(2560, 1440), _table),
  ]) {
    for (final (language, scale, theme) in [
      ('en', 1.0, AppTheme.light),
      ('en', 2.0, AppTheme.dark),
      ('hi', 1.0, AppTheme.dark),
      ('hi', 2.0, AppTheme.light),
      ('gu', 1.0, AppTheme.light),
      ('gu', 2.0, AppTheme.dark),
    ]) {
      testWidgets('lays out at $size in $language with ${scale}x text', (
        tester,
      ) async {
        tester.setScreen(size);
        await tester.pumpScreen(
          _page(),
          audits: _source(),
          textScale: scale,
          theme: theme,
          locale: Locale(language),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        await tester.drag(
          find.byType(CustomScrollView),
          const Offset(0, -20000),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.byType(layout), findsOneWidget);
      });
    }
  }

  testWidgets('builds rows while scrolling, under a pinned header', (
    tester,
  ) async {
    tester.setScreen(const Size(1366, 768));
    await tester.pumpScreen(_page(), audits: _source(300));
    await tester.pumpAndSettle();
    expect(find.text(en.recordCount(300)), findsOneWidget);
    expect(
      find.descendant(of: find.byType(_table), matching: find.text('300')),
      findsNothing,
    );

    final scroll = tester.state<ScrollableState>(
      find
          .descendant(
            of: find.byType(CustomScrollView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    scroll.position.jumpTo(4000);
    await tester.pumpAndSettle();
    final top = tester.getTopLeft(find.byType(CustomScrollView)).dy;
    expect(
      tester.getCenter(find.text(en.checkListName)).dy,
      inInclusiveRange(top, top + 80),
    );

    await tester.tap(find.byTooltip(en.backToTop));
    await tester.pumpAndSettle();
    expect(scroll.position.pixels, 0);
  });

  testWidgets('filter labels line up on desktop', (tester) async {
    tester.setScreen(_desktop);
    await tester.pumpScreen(
      _page(),
      audits: _source(),
      theme: AppTheme.light.copyWith(visualDensity: VisualDensity.compact),
    );
    await tester.pumpAndSettle();
    final tops = [
      for (final label in [
        en.searchAuditDate,
        en.searchLine,
        en.searchCheckList,
        en.searchStatus,
      ])
        tester.getTopLeft(find.text(label)).dy,
    ];
    expect(tops, everyElement(closeTo(tops.first, 0.5)));
  });

  testWidgets('typing filters, suggestions fill, clear resets', (tester) async {
    tester.setScreen(_desktop);
    await tester.pumpScreen(_page(), audits: _source());
    await tester.pumpAndSettle();

    await tester.enterText(_field(en.searchLine), 'pl');
    await tester.pumpAndSettle();
    expect(find.text(en.filteredCount(11, 23)), findsOneWidget);

    await tester.tap(
      find.descendant(of: find.byType(ListView), matching: find.text('PL2')),
    );
    await tester.pumpAndSettle();

    await tester.enterText(_field(en.searchCheckList), 'nothing');
    await tester.pumpAndSettle();
    expect(find.text(en.noAudits), findsOneWidget);

    await tester.tap(find.text(en.clearFilters).first);
    await tester.pumpAndSettle();
    expect(find.text(en.recordCount(23)), findsOneWidget);
    expect(
      tester.widget<TextField>(_field(en.searchLine)).controller!.text,
      isEmpty,
    );
  });

  testWidgets('status tiles and the status field share one filter', (
    tester,
  ) async {
    tester.setScreen(_desktop);
    await tester.pumpScreen(_page(), audits: _source());
    await tester.pumpAndSettle();

    final tile = find.text(en.statusPending).first;
    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(find.text(en.filteredCount(1, 23)), findsOneWidget);
    final field = find.byType(AppDropdown<AuditStatus?>);
    expect(
      find.descendant(of: field, matching: find.text(en.statusPending)),
      findsOneWidget,
    );
    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(find.text(en.recordCount(23)), findsOneWidget);

    await tester.tap(field);
    await tester.pumpAndSettle();
    await tester.tap(find.text(en.statusInProgress).last);
    await tester.pumpAndSettle();
    expect(find.text(en.filteredCount(22, 23)), findsOneWidget);
  });

  testWidgets('header sorts, and the date picker filters', (tester) async {
    tester.setScreen(_desktop);
    await tester.pumpScreen(
      _page(),
      audits: FakeAuditDataSource([
        testAudit(1, line: 'Z9', date: DateTime.now()),
        testAudit(2, line: 'A1', date: DateTime(2020)),
      ]),
    );
    await tester.pumpAndSettle();
    double y(String text) => tester.getTopLeft(find.text(text)).dy;
    expect(y('Z9'), lessThan(y('A1')));

    await tester.tap(find.text(en.lineName));
    await tester.pumpAndSettle();
    expect(y('A1'), lessThan(y('Z9')));

    await tester.tap(find.byTooltip(en.pickDate));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('A1'), findsNothing);
    expect(find.text('Z9'), findsOneWidget);

    await tester.tap(find.byTooltip(en.clearDate));
    await tester.pumpAndSettle();
    expect(find.text('A1'), findsOneWidget);
  });

  testWidgets('cards sort from the menu', (tester) async {
    tester.setScreen(const Size(390, 1600));
    await tester.pumpScreen(_page(), audits: _source(4));
    await tester.pumpAndSettle();
    int first() =>
        tester.widgetList<AuditCard>(find.byType(AuditCard)).first.record.id;
    expect(first(), 1);

    await tester.tap(find.text(en.sortBy));
    await tester.pumpAndSettle();
    await tester.tap(find.text(en.auditDate).last);
    await tester.pumpAndSettle();
    expect(first(), 4);
  });

  testWidgets('filters collapse, and play or a row opens the audit', (
    tester,
  ) async {
    tester.setScreen(_desktop);
    final opened = <int>[];
    await tester.pumpScreen(
      _page((audit) => opened.add(audit.id)),
      audits: _source(),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(en.hideFilters));
    await tester.pumpAndSettle();
    expect(find.text(en.searchLine), findsNothing);

    await tester.tap(find.byTooltip(en.openInspection).first);
    await tester.tap(find.text('2026-12-26'));
    expect(opened, [1, 2]);
  });

  testWidgets('loads, fails, retries, and keeps data on a failed refresh', (
    tester,
  ) async {
    tester.setScreen(_desktop);
    final source = _source()..error = const FormatException();
    await tester.pumpScreen(_page(), audits: source);
    expect(find.byType(AppSkeletonList), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text(en.loadFailed), findsOneWidget);
    expect(source.calls, 1);

    source.error = null;
    await tester.tap(find.text(en.retry));
    await tester.pumpAndSettle();
    expect(find.byType(_table), findsOneWidget);

    source.error = const FormatException();
    await tester.tap(find.byTooltip(en.refresh));
    await tester.pumpAndSettle();
    expect(find.text(en.unexpectedError), findsOneWidget);
    expect(find.byType(_table), findsOneWidget);
  });
}
