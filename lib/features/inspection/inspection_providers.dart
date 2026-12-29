import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/demo_inspection_data_source.dart';
import 'data/inspection_data_source.dart';
import 'data/inspection_repository_impl.dart';
import 'domain/inspection_repository.dart';

/// Swap in the real API here. Until then debug and profile builds show a
/// sample checklist, and release builds report that no server is connected.
final inspectionDataSourceProvider = Provider<InspectionDataSource>(
  (ref) => kReleaseMode
      ? const UnavailableInspectionDataSource()
      : DemoInspectionDataSource(),
);

final inspectionRepositoryProvider = Provider<InspectionRepository>(
  (ref) => InspectionRepositoryImpl(ref.watch(inspectionDataSourceProvider)),
);
