import 'package:flutter/material.dart';

import '../../../core/localization/l10n.dart';
import '../../../core/theme/app_palette.dart';
import '../domain/inspection_progress.dart';

extension CheckDecisionStyle on CheckDecision {
  String label(AppLocalizations l10n) => switch (this) {
    CheckDecision.ok => l10n.decisionOk,
    CheckDecision.ng => l10n.decisionNg,
    CheckDecision.na => l10n.decisionNa,
  };

  Color color(BuildContext context) => switch (this) {
    CheckDecision.ok => context.palette.statusSuccess,
    CheckDecision.ng => context.colors.error,
    CheckDecision.na => context.palette.statusPending,
  };

  IconData get icon => switch (this) {
    CheckDecision.ok => Icons.check_circle_rounded,
    CheckDecision.ng => Icons.cancel_rounded,
    CheckDecision.na => Icons.block_rounded,
  };
}
