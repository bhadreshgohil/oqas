import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/result.dart';
import '../../domain/inspection_item.dart';
import '../../inspection_providers.dart';

/// Checklist items of one audit, by audit id.
final inspectionItemsProvider = FutureProvider.autoDispose
    .family<List<InspectionItem>, int>(
      (ref, auditId) async => switch (await ref
          .watch(inspectionRepositoryProvider)
          .fetchItems(auditId)) {
        Ok(:final value) => value,
        Err(:final failure) => throw failure,
      },
      retry: (_, _) => null,
    );

final inspectionQueryProvider =
    NotifierProvider.autoDispose<InspectionQueryController, InspectionQuery>(
      InspectionQueryController.new,
    );

class InspectionQueryController extends Notifier<InspectionQuery> {
  @override
  InspectionQuery build() => const InspectionQuery();

  void setName(String name) => state = state.copyWith(name: name);

  void setSpec(String spec) => state = state.copyWith(spec: spec);

  void clearFilters() => state = InspectionQuery(sort: state.sort);

  void toggleSort(InspectionColumn column) =>
      state = state.copyWith(sort: state.sort.toggled(column));
}
