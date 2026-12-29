import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oqas/app/router/app_routes.dart';
import 'package:oqas/app/shell/app_shell.dart';
import 'package:oqas/core/constants/app_strings.dart';
import 'package:oqas/core/theme/app_theme.dart';
import 'package:oqas/core/utils/sort_state.dart';
import 'package:oqas/core/widgets/widgets.dart';
import 'package:oqas/features/inspection/data/demo_inspection_data_source.dart';
import 'package:oqas/features/inspection/domain/inspection_item.dart';
import 'package:oqas/features/inspection/domain/inspection_progress.dart';
import 'package:oqas/features/inspection/presentation/controllers/inspection_progress_controller.dart';
import 'package:oqas/features/inspection/presentation/screens/inspection_screen.dart';

import '../../helpers/test_app.dart';

const _table = AppSliverTable<InspectionItem, InspectionColumn>;

Widget _page({VoidCallback? onBack, VoidCallback? onStart}) => AppShell(
  location: AppRoutes.inspection(1),
  child: InspectionScreen(
    auditId: 1,
    onBack: onBack ?? () {},
    onStart: onStart ?? () {},
  ),
);

Finder _field(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(AppTextField)),
  matching: find.byType(TextField),
);

void main() {
  late List<InspectionItem> sample;
  setUpAll(() async => sample = await DemoInspectionDataSource().fetchItems(1));

  Future<void> open(
    WidgetTester tester,
    Size size, {
    double textScale = 1,
    ThemeData? theme,
    String language = 'en',
    FakeInspectionDataSource? source,
    VoidCallback? onBack,
    VoidCallback? onStart,
  }) async {
    tester.setScreen(size);
    await tester.pumpScreen(
      _page(onBack: onBack, onStart: onStart),
      audits: FakeAuditDataSource([testAudit(1, line: 'PL7')]),
      inspection: source ?? FakeInspectionDataSource(sample),
      textScale: textScale,
      theme: theme,
      locale: Locale(language),
    );
    await tester.pumpAndSettle();
  }

  test('sample checklist mirrors the reference page', () {
    expect(sample, hasLength(33));
    expect((sample.first.number, sample.last.number), (14, 33));
    expect((sample.first.lowerLimit, sample.first.upperLimit), (0, 10));
    expect(sample.where((i) => i.upperLimit != null).map((i) => i.number), [
      14,
      19,
      20,
      23,
    ]);
  });

  test('searches both fields and sorts missing limits last', () {
    const query = InspectionQuery(name: 'work', spec: 'instructions');
    expect(query.applyTo(sample).map((i) => i.number), [10]);

    const byLimit = InspectionQuery(
      sort: SortState(column: InspectionColumn.upperLimit),
    );
    expect(byLimit.applyTo(sample).take(4).map((i) => i.upperLimit), [
      10,
      10,
      100,
      600,
    ]);
  });

  for (final (size, layout) in const [
    (Size(320, 568), AppSliverCards),
    (Size(844, 390), AppSliverCards),
    (Size(820, 1180), AppSliverCards),
    (Size(900, 700), _table),
    (Size(1920, 912), _table),
  ]) {
    for (final language in ['en', 'hi', 'gu']) {
      for (final scale in [1.0, 2.0]) {
        testWidgets('lays out at $size in $language with ${scale}x text', (
          tester,
        ) async {
          await open(
            tester,
            size,
            textScale: scale,
            language: language,
            theme: scale == 1 ? AppTheme.light : AppTheme.dark,
          );
          expect(tester.takeException(), isNull);
          await tester.drag(
            find.byType(CustomScrollView),
            const Offset(0, -30000),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          expect(find.byType(layout), findsOneWidget);
          expect(find.byType(AppButton).hitTestable(), findsWidgets);
        });
      }
    }
  }

  testWidgets('shows the audit, filters, clears and goes back', (tester) async {
    var backs = 0;
    await open(tester, const Size(1920, 1000), onBack: () => backs++);
    expect(find.textContaining('PL7'), findsOneWidget);
    expect(find.text(en.recordCount(33)), findsOneWidget);

    await tester.enterText(_field(en.searchSpec), 'no abnormality');
    await tester.pumpAndSettle();
    expect(find.text(en.filteredCount(6, 33)), findsOneWidget);
    await tester.enterText(_field(en.searchInspItem), 'ESD');
    await tester.pumpAndSettle();
    expect(find.text(en.filteredCount(1, 33)), findsOneWidget);
    await tester.tap(find.text(en.clearFilters));
    await tester.pumpAndSettle();
    expect(find.text(en.recordCount(33)), findsOneWidget);

    await tester.tap(find.byTooltip(en.goBack));
    expect(backs, 1);
  });

  for (final size in const [Size(390, 844), Size(1366, 768)]) {
    testWidgets('the end of the page is fully visible at $size', (
      tester,
    ) async {
      await open(tester, size);
      for (var i = 0; i < 4; i++) {
        await tester.drag(
          find.byType(CustomScrollView),
          const Offset(0, -9000),
        );
        await tester.pumpAndSettle();
      }
      final page = tester.getRect(find.byType(CustomScrollView));
      final footer = tester.getRect(find.text(AppStrings.appCopyright));
      expect(find.text('33').hitTestable(), findsWidgets);
      expect(footer.bottom, lessThan(page.bottom));
      if (size.width < 600) {
        final button = tester.getRect(find.byTooltip(en.backToTop));
        expect(footer.overlaps(button), isFalse);
      }
    });
  }

  testWidgets('the start button follows the progress', (tester) async {
    var starts = 0;
    const ok = CheckResult(decision: CheckDecision.ok, score: 5);
    final source = FakeInspectionDataSource(sample);
    await open(
      tester,
      const Size(390, 844),
      source: source,
      onStart: () => starts++,
    );
    await tester.tap(find.text(en.startInspection));
    expect(starts, 1);

    Future<void> reload(InspectionProgress progress) async {
      source.progress = progress;
      ProviderScope.containerOf(
        tester.element(find.byType(InspectionScreen)),
      ).invalidate(inspectionProgressProvider(1));
      await tester.pumpAndSettle();
    }

    await reload(const InspectionProgress(results: {1: ok}, onHold: true));
    expect(find.text('${en.resumeInspection} (1/33)'), findsOneWidget);
    expect(find.text(en.onHold), findsOneWidget);

    await reload(
      InspectionProgress(results: {for (final item in sample) item.id: ok}),
    );
    expect(find.text(en.viewResults), findsOneWidget);
    expect(find.text(en.onHold), findsNothing);
  });

  testWidgets('a failed load can be retried', (tester) async {
    final source = FakeInspectionDataSource(
      sample,
      error: const FormatException(),
    );
    await open(tester, const Size(1366, 1000), source: source);
    expect(find.text(en.loadFailed), findsOneWidget);
    source.error = null;
    await tester.tap(find.text(en.retry));
    await tester.pumpAndSettle();
    expect(find.byType(_table), findsOneWidget);
  });
}
