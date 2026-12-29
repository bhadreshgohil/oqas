import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/media/image_source_picker.dart';
import '../../../auth/presentation/controllers/session_controller.dart';
import '../../domain/inspection_item.dart';
import '../../domain/inspection_progress.dart';
import 'inspection_progress_controller.dart';

enum ImageProblem { unsupported, unavailable }

@immutable
class CheckpointState {
  const CheckpointState({
    this.position,
    this.drafts = const {},
    this.saving,
    this.leaving = false,
    this.rejected,
    this.failure,
    this.imageProblem,
  });

  /// Checkpoint the user moved to, or null to continue at the first one
  /// without a decision.
  final int? position;

  /// Unsaved entries by item id.
  final Map<int, CheckDraft> drafts;

  /// Decision being saved.
  final CheckDecision? saving;

  /// A hold or abort is being sent.
  final bool leaving;

  /// Last decision refused because fields were missing.
  final CheckDecision? rejected;
  final Failure? failure;
  final ImageProblem? imageProblem;

  bool get isBusy => saving != null || leaving;

  /// Index of the checkpoint to show, or null when all have a decision.
  int? currentIndex(List<InspectionItem> items, InspectionProgress progress) {
    final position = this.position;
    if (position != null && position < items.length) return position;
    final next = items.indexWhere((i) => !progress.results.containsKey(i.id));
    return next < 0 ? null : next;
  }

  CheckDraft draftOf(InspectionItem item, InspectionProgress progress) {
    final saved = progress.results[item.id];
    return drafts[item.id] ??
        (saved == null ? const CheckDraft() : CheckDraft.of(saved));
  }
}

/// Entries survive leaving the page, but not signing out.
final checkpointProvider =
    NotifierProvider.family<CheckpointController, CheckpointState, int>(
      CheckpointController.new,
    );

class CheckpointController extends Notifier<CheckpointState> {
  CheckpointController(this.auditId);

  final int auditId;

  InspectionProgressController get _progress =>
      ref.read(inspectionProgressProvider(auditId).notifier);

  @override
  CheckpointState build() {
    ref.watch(sessionProvider);
    return const CheckpointState();
  }

  void goTo(int? position) {
    if (state.isBusy) return;
    state = CheckpointState(position: position, drafts: state.drafts);
  }

  void edit(int itemId, CheckDraft draft) => state = CheckpointState(
    position: state.position,
    drafts: {...state.drafts, itemId: draft},
    saving: state.saving,
    leaving: state.leaving,
    rejected: state.rejected,
  );

  Future<void> attachImage(
    int itemId,
    CheckDraft Function() current, {
    bool camera = false,
  }) async {
    ImageProblem? problem;
    try {
      final image = await ref
          .read(imageSourcePickerProvider)
          .pick(camera: camera);
      if (image == null) return;
      if (image.isSupported) {
        // Read the draft now: remarks may have changed while picking.
        return edit(itemId, current().copyWith(defectImage: () => image));
      }
      problem = ImageProblem.unsupported;
    } on Exception {
      problem = ImageProblem.unavailable;
    }
    state = CheckpointState(
      position: state.position,
      drafts: state.drafts,
      saving: state.saving,
      leaving: state.leaving,
      rejected: state.rejected,
      imageProblem: problem,
    );
  }

  /// Saves [decision] and moves on to the next open checkpoint, unless a
  /// required field is empty or the server refuses.
  Future<void> decide(
    int itemId,
    CheckDraft draft,
    CheckDecision decision,
  ) async {
    if (state.isBusy) return;
    final position = state.position;
    if (draft.missingFor(decision).isNotEmpty) {
      state = CheckpointState(
        position: position,
        drafts: state.drafts,
        rejected: decision,
      );
      return;
    }
    state = CheckpointState(
      position: position,
      drafts: state.drafts,
      saving: decision,
    );
    final failure = await _progress.saveResult(itemId, draft.decide(decision));
    state = failure == null
        ? CheckpointState(drafts: {...state.drafts}..remove(itemId))
        : CheckpointState(
            position: position,
            drafts: state.drafts,
            failure: failure,
          );
  }

  /// Pauses the inspection. True when the page can be closed.
  Future<bool> hold() => _leave(_progress.hold, keepDrafts: true);

  /// Deletes all answers. True when the page can be closed.
  Future<bool> abort() => _leave(_progress.abort, keepDrafts: false);

  Future<bool> _leave(
    Future<Failure?> Function() send, {
    required bool keepDrafts,
  }) async {
    if (state.isBusy) return false;
    final position = state.position;
    state = CheckpointState(
      position: position,
      drafts: state.drafts,
      leaving: true,
    );
    final failure = await send();
    state = failure == null
        ? CheckpointState(drafts: keepDrafts ? state.drafts : const {})
        : CheckpointState(
            position: position,
            drafts: state.drafts,
            failure: failure,
          );
    return failure == null;
  }
}
