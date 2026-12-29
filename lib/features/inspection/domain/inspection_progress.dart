import 'package:flutter/foundation.dart';

import '../../../core/media/picked_image.dart';

enum CheckDecision { ok, ng, na }

/// Scores offered for a checkpoint, worst to best.
const List<int> inspectionScores = [1, 2, 3, 4, 5];

/// Saved outcome of one checkpoint.
@immutable
class CheckResult {
  const CheckResult({
    required this.decision,
    this.score,
    this.remarks = '',
    this.defectImage,
  });

  final CheckDecision decision;
  final int? score;
  final String remarks;
  final PickedImage? defectImage;
}

enum CheckField { score, remarks }

/// What the inspector has entered for a checkpoint but not yet saved.
@immutable
class CheckDraft {
  const CheckDraft({this.score, this.remarks = '', this.defectImage});

  CheckDraft.of(CheckResult result)
    : score = result.score,
      remarks = result.remarks,
      defectImage = result.defectImage;

  final int? score;
  final String remarks;
  final PickedImage? defectImage;

  /// Fields that must be filled in before [decision] can be saved. NA needs
  /// nothing, because there was nothing to inspect.
  Set<CheckField> missingFor(CheckDecision decision) => {
    if (decision != CheckDecision.na && score == null) CheckField.score,
    if (decision == CheckDecision.ng && remarks.trim().isEmpty)
      CheckField.remarks,
  };

  CheckResult decide(CheckDecision decision) => CheckResult(
    decision: decision,
    score: score,
    remarks: remarks.trim(),
    defectImage: defectImage,
  );

  /// [defectImage] takes a function so it can be reset to null.
  CheckDraft copyWith({
    int? score,
    String? remarks,
    PickedImage? Function()? defectImage,
  }) => CheckDraft(
    score: score ?? this.score,
    remarks: remarks ?? this.remarks,
    defectImage: defectImage == null ? this.defectImage : defectImage(),
  );
}

/// Results recorded so far for one audit.
@immutable
class InspectionProgress {
  const InspectionProgress({this.results = const {}, this.onHold = false});

  /// Results by item id.
  final Map<int, CheckResult> results;
  final bool onHold;

  int count(CheckDecision decision) =>
      results.values.where((r) => r.decision == decision).length;

  InspectionProgress withResult(int itemId, CheckResult result) =>
      InspectionProgress(results: {...results, itemId: result});

  InspectionProgress held() =>
      InspectionProgress(results: results, onHold: true);
}
