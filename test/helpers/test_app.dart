import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oqas/core/localization/l10n.dart';
import 'package:oqas/core/media/image_source_picker.dart';
import 'package:oqas/core/media/picked_image.dart';
import 'package:oqas/core/theme/app_theme.dart';
import 'package:oqas/features/audit/audit_providers.dart';
import 'package:oqas/features/audit/data/audit_data_source.dart';
import 'package:oqas/features/audit/domain/audit_record.dart';
import 'package:oqas/features/auth/auth_providers.dart';
import 'package:oqas/features/auth/data/datasources/auth_data_source.dart';
import 'package:oqas/features/inspection/data/inspection_data_source.dart';
import 'package:oqas/features/inspection/domain/inspection_item.dart';
import 'package:oqas/features/inspection/domain/inspection_progress.dart';
import 'package:oqas/features/inspection/inspection_providers.dart';

/// English texts, for finding widgets by what the user reads.
final AppLocalizations en = lookupAppLocalizations(const Locale('en'));

/// Data source whose behaviour is supplied by the test.
class FakeAuthDataSource implements AuthDataSource {
  FakeAuthDataSource(this.onSignIn);

  final Future<String> Function(String username, String password) onSignIn;
  int calls = 0;

  @override
  Future<String> signIn({required String username, required String password}) {
    calls++;
    return onSignIn(username, password);
  }
}

/// Returns [records] at once; throws [error] instead while it is set.
class FakeAuditDataSource implements AuditDataSource {
  FakeAuditDataSource(this.records, {this.error});

  List<AuditRecord> records;
  Exception? error;
  int calls = 0;

  @override
  Future<List<AuditRecord>> fetchAudits() async {
    calls++;
    if (error case final error?) throw error;
    return records;
  }
}

/// Returns [items] for every audit; throws [error] instead while it is set.
class FakeInspectionDataSource implements InspectionDataSource {
  FakeInspectionDataSource(
    this.items, {
    this.error,
    this.progress = const InspectionProgress(),
  });

  List<InspectionItem> items;
  Exception? error;
  InspectionProgress progress;

  @override
  Future<List<InspectionItem>> fetchItems(int auditId) => _reply(() => items);

  @override
  Future<InspectionProgress> fetchProgress(int auditId) =>
      _reply(() => progress);

  @override
  Future<void> saveResult(int auditId, int itemId, CheckResult result) =>
      _reply(() => progress = progress.withResult(itemId, result));

  @override
  Future<void> hold(int auditId) => _reply(() => progress = progress.held());

  @override
  Future<void> abort(int auditId) =>
      _reply(() => progress = const InspectionProgress());

  Future<T> _reply<T>(T Function() answer) async {
    if (error case final error?) throw error;
    return answer();
  }
}

/// Returns whatever [onPick] gives, instead of opening a file dialog.
class FakeImagePicker implements ImageSourcePicker {
  FakeImagePicker(this.onPick, {this.hasCamera = false});

  PickedImage? Function() onPick;

  @override
  final bool hasCamera;

  @override
  Future<PickedImage?> pick({bool camera = false}) async => onPick();
}

AuditRecord testAudit(
  int id, {
  String line = 'L01',
  String checklist = 'Daily Process Audit',
  AuditStatus status = AuditStatus.inProgress,
  DateTime? date,
}) => AuditRecord(
  id: id,
  date: date ?? DateTime(2026, 12, 28).subtract(Duration(days: id)),
  productName: 'TV',
  lineName: line,
  checklistName: checklist,
  shift: 'Shift No 1',
  status: status,
  frequency: AuditFrequency.day,
);

extension TestApp on WidgetTester {
  void setScreen(Size size) {
    view
      ..devicePixelRatio = 1
      ..physicalSize = size;
    addTearDown(view.reset);
  }

  Future<void> pumpScreen(
    Widget child, {
    AuthDataSource? auth,
    AuditDataSource? audits,
    InspectionDataSource? inspection,
    ImageSourcePicker? picker,
    Locale locale = const Locale('en'),
    ThemeData? theme,
    double textScale = 1,
  }) => pumpWidget(
    ProviderScope(
      overrides: [
        if (auth != null) authDataSourceProvider.overrideWithValue(auth),
        if (audits != null) auditDataSourceProvider.overrideWithValue(audits),
        if (inspection != null)
          inspectionDataSourceProvider.overrideWithValue(inspection),
        if (picker != null) imageSourcePickerProvider.overrideWithValue(picker),
      ],
      child: MaterialApp(
        theme: theme ?? AppTheme.light,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: child,
      ),
    ),
  );
}
