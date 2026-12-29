import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../domain/inspection_progress.dart';
import '../../inspection_providers.dart';

/// Results recorded for one audit, by audit id.
final inspectionProgressProvider = AsyncNotifierProvider.autoDispose
    .family<InspectionProgressController, InspectionProgress, int>(
      InspectionProgressController.new,
      retry: (_, _) => null,
    );

class InspectionProgressController extends AsyncNotifier<InspectionProgress> {
  InspectionProgressController(this.auditId);

  final int auditId;

  @override
  Future<InspectionProgress> build() async => switch (await ref
      .watch(inspectionRepositoryProvider)
      .fetchProgress(auditId)) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };

  Future<Failure?> saveResult(int itemId, CheckResult result) => _send(
    ref.read(inspectionRepositoryProvider).saveResult(auditId, itemId, result),
    (progress) => progress.withResult(itemId, result),
  );

  Future<Failure?> hold() => _send(
    ref.read(inspectionRepositoryProvider).hold(auditId),
    (progress) => progress.held(),
  );

  Future<Failure?> abort() => _send(
    ref.read(inspectionRepositoryProvider).abort(auditId),
    (_) => const InspectionProgress(),
  );

  /// Applies [update] once the server has accepted [request].
  Future<Failure?> _send(
    Future<Result<void>> request,
    InspectionProgress Function(InspectionProgress) update,
  ) async {
    switch (await request) {
      case Err(:final failure):
        return failure;
      case Ok():
        if (ref.mounted) {
          state = AsyncData(update(state.value ?? const InspectionProgress()));
        }
        return null;
    }
  }
}
