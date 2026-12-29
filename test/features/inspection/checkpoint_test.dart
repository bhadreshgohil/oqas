import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oqas/app/router/app_routes.dart';
import 'package:oqas/app/shell/app_shell.dart';
import 'package:oqas/core/media/picked_image.dart';
import 'package:oqas/core/theme/app_theme.dart';
import 'package:oqas/core/widgets/widgets.dart';
import 'package:oqas/features/inspection/domain/inspection_item.dart';
import 'package:oqas/features/inspection/domain/inspection_progress.dart';
import 'package:oqas/features/inspection/presentation/screens/checkpoint_screen.dart';

import '../../helpers/test_app.dart';

const _desktop = Size(1920, 1500);

final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGA'
  'WjR9awAAAABJRU5ErkJggg==',
);

List<InspectionItem> _items(int count) => [
  for (var i = 1; i <= count; i++)
    InspectionItem(
      id: i,
      number: i * 10,
      name: 'Question $i: is every connector clamped, locked and taped?',
      method: 'Look',
      spec: 'Parts should be tight, fixed and free of loose wires',
      upperLimit: i == 1 ? 600 : null,
      referenceImages: const [
        ReferenceImage(label: 'Sample A'),
        ReferenceImage(label: 'Sample B'),
      ],
    ),
];

void main() {
  Future<FakeInspectionDataSource> open(
    WidgetTester tester,
    Size size, {
    FakeInspectionDataSource? source,
    FakeImagePicker? picker,
    double textScale = 1,
    String language = 'en',
    ThemeData? theme,
    VoidCallback? onExit,
  }) async {
    final data = source ?? FakeInspectionDataSource(_items(3));
    tester.setScreen(size);
    await tester.pumpScreen(
      AppShell(
        location: AppRoutes.checkpoint(1),
        child: CheckpointScreen(
          auditId: 1,
          onExit: onExit ?? () {},
          onHome: () {},
        ),
      ),
      audits: FakeAuditDataSource([testAudit(1, line: 'PL7')]),
      inspection: data,
      picker: picker ?? FakeImagePicker(() => null, hasCamera: true),
      textScale: textScale,
      theme: theme,
      locale: Locale(language),
    );
    await tester.pumpAndSettle();
    return data;
  }

  final remarks = find.byType(TextField);

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> chooseScore(WidgetTester tester, String score) async {
    await tap(tester, find.byType(AppDropdown<int>));
    await tester.tap(find.text(score).last);
    await tester.pumpAndSettle();
  }

  for (final size in const [
    Size(320, 568),
    Size(390, 844),
    Size(844, 390),
    Size(820, 1180),
    Size(1024, 768),
    Size(1366, 768),
    Size(1920, 1080),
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
          for (var i = 0; i < 4; i++) {
            await tester.drag(
              find.byType(CustomScrollView),
              const Offset(0, -900),
            );
            await tester.pumpAndSettle();
          }
          expect(tester.takeException(), isNull);
        });
      }
    }
  }

  testWidgets('shows the audit, the question and its limits', (tester) async {
    await open(tester, _desktop);
    expect(find.text('PL7'), findsOneWidget);
    expect(find.text(en.checkpointNumber(10)), findsOneWidget);
    expect(find.text(en.positionOf(1, 3)), findsOneWidget);
    expect(find.text('600'), findsOneWidget);
    expect(find.text('-'), findsNWidgets(2));
  });

  testWidgets('NG needs a score and remarks; errors clear when filled in', (
    tester,
  ) async {
    final source = await open(tester, _desktop);
    await tap(tester, find.text(en.decisionNg));
    expect(find.text(en.scoreRequired), findsOneWidget);
    expect(find.text(en.remarksRequired), findsOneWidget);
    expect(source.progress.results, isEmpty);

    await chooseScore(tester, '2');
    expect(find.text(en.scoreRequired), findsNothing);
    await tester.enterText(remarks, ' Loose wire ');
    await tester.pumpAndSettle();
    expect(find.text(en.remarksRequired), findsNothing);

    await tap(tester, find.text(en.decisionNg));
    final saved = source.progress.results[1]!;
    expect(
      (saved.decision, saved.score, saved.remarks),
      (CheckDecision.ng, 2, 'Loose wire'),
    );
    expect(find.text(en.positionOf(2, 3)), findsOneWidget);
    expect(tester.widget<TextField>(remarks).controller!.text, isEmpty);
  });

  testWidgets('OK needs a score only, NA needs nothing', (tester) async {
    final source = await open(tester, _desktop);
    await tap(tester, find.text(en.decisionOk));
    expect(find.text(en.scoreRequired), findsOneWidget);
    expect(find.text(en.remarksRequired), findsNothing);
    await tap(tester, find.text(en.decisionNa));
    expect(source.progress.results[1]!.decision, CheckDecision.na);
  });

  testWidgets('ends with a summary, and answers can be corrected', (
    tester,
  ) async {
    final source = await open(tester, _desktop);
    for (var i = 0; i < 3; i++) {
      await tap(tester, find.text(en.decisionNa));
    }
    expect(find.text(en.inspectionComplete), findsOneWidget);

    await tap(tester, find.text(en.reviewAnswers));
    await tap(tester, find.byTooltip(en.nextCheckpoint));
    expect(find.text(en.positionOf(2, 3)), findsOneWidget);
    await chooseScore(tester, '4');
    await tap(tester, find.text(en.decisionOk));
    expect(find.text(en.inspectionComplete), findsOneWidget);
    expect(source.progress.results[2]!.score, 4);
    expect(source.progress.count(CheckDecision.na), 2);
  });

  testWidgets('going back keeps what was typed but not saved', (tester) async {
    await open(tester, _desktop);
    await tap(tester, find.text(en.decisionNa));
    await tester.enterText(remarks, 'half done');
    await tap(tester, find.byTooltip(en.previousCheckpoint));
    expect(find.text('half done'), findsNothing);
    await tap(tester, find.byTooltip(en.nextCheckpoint));
    expect(find.text('half done'), findsOneWidget);
  });

  testWidgets('a refused save keeps the entries and says so', (tester) async {
    final source = await open(tester, _desktop);
    await chooseScore(tester, '3');
    source.error = const FormatException();
    await tap(tester, find.text(en.decisionOk));
    expect(find.text(en.unexpectedError), findsOneWidget);
    expect(find.text(en.positionOf(1, 3)), findsOneWidget);
    source.error = null;
    await tap(tester, find.text(en.decisionOk));
    expect(source.progress.results[1]!.score, 3);
  });

  testWidgets('attaches, rejects and removes a defect image', (tester) async {
    PickedImage? next = PickedImage(name: 'defect.png', bytes: _png);
    final picker = FakeImagePicker(() => next, hasCamera: true);
    final source = await open(tester, _desktop, picker: picker);
    await tap(tester, find.text(en.chooseFile));
    expect(find.text('defect.png'), findsNWidgets(2));

    // A cancelled dialog and a wrong file both keep the earlier image.
    next = null;
    await tap(tester, find.byTooltip(en.takePhoto));
    next = PickedImage(name: 'notes.png', bytes: Uint8List.fromList([1, 2]));
    await tap(tester, find.text(en.chooseFile));
    expect(find.text(en.imageNotSupported), findsOneWidget);
    expect(find.text('defect.png'), findsNWidgets(2));

    picker.onPick = () => throw const FormatException();
    await tap(tester, find.byTooltip(en.takePhoto));
    expect(find.text(en.imageFailed), findsOneWidget);

    await tap(tester, find.text(en.decisionNa));
    expect(source.progress.results[1]!.defectImage!.name, 'defect.png');
    await tap(tester, find.byTooltip(en.previousCheckpoint));
    await tap(tester, find.byTooltip(en.removeImage));
    expect(find.text('defect.png'), findsNothing);
  });

  testWidgets('reference pictures move with the arrows', (tester) async {
    await open(tester, _desktop);
    expect(find.text(en.imageOf(1, 2)), findsOneWidget);
    await tap(tester, find.byTooltip(en.nextImage));
    expect(find.text(en.imageOf(2, 2)), findsOneWidget);
    expect(find.text('Sample B'), findsOneWidget);
    await tap(tester, find.byTooltip(en.nextImage));
    expect(find.text(en.imageOf(1, 2)), findsOneWidget);
  });

  testWidgets('hold and abort only leave when the server agrees', (
    tester,
  ) async {
    var exits = 0;
    final source = await open(tester, _desktop, onExit: () => exits++);
    source.error = const FormatException();
    await tap(tester, find.text(en.onHold));
    expect(exits, 0);
    expect(find.text(en.unexpectedError), findsOneWidget);
    source.error = null;
    await tap(tester, find.text(en.onHold));
    expect(exits, 1);
    expect(source.progress.onHold, isTrue);
  });

  testWidgets('the next checkpoint starts at its top on a phone', (
    tester,
  ) async {
    await open(tester, const Size(390, 844));
    await tap(tester, find.text(en.decisionNa));
    final page = tester.getRect(find.byType(CustomScrollView));
    final banner = tester.getRect(find.text(en.checkpointNumber(20)));
    expect(banner.top, inInclusiveRange(page.top, page.top + 60));
  });

  testWidgets('a failed load can be retried', (tester) async {
    final source = FakeInspectionDataSource(
      _items(3),
      error: const FormatException(),
    );
    await open(tester, _desktop, source: source);
    expect(find.text(en.loadFailed), findsOneWidget);
    source.error = null;
    await tap(tester, find.text(en.retry));
    expect(find.text(en.positionOf(1, 3)), findsOneWidget);
  });

  test('image type is read from the content', () {
    PickedImage image(List<int> bytes) =>
        PickedImage(name: 'x.png', bytes: Uint8List.fromList(bytes));
    expect(image(_png).isSupported, isTrue);
    expect(image([0xFF, 0xD8, 0xFF, 0xE0]).isSupported, isTrue);
    expect(image('RIFF1234WEBPVP8 '.codeUnits).isSupported, isTrue);
    expect(image('GIF89a'.codeUnits).isSupported, isFalse);
    expect(image([]).isSupported, isFalse);
  });
}
