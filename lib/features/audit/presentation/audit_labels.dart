import 'package:flutter/material.dart';

import '../../../core/localization/l10n.dart';
import '../../../core/theme/app_palette.dart';
import '../domain/audit_record.dart';

extension AuditStatusStyle on AuditStatus {
  String label(AppLocalizations l10n) => switch (this) {
    AuditStatus.pending => l10n.statusPending,
    AuditStatus.inProgress => l10n.statusInProgress,
    AuditStatus.cmWaiting => l10n.statusCmWaiting,
  };

  Color color(BuildContext context) => switch (this) {
    AuditStatus.pending => context.palette.statusPending,
    AuditStatus.inProgress => context.palette.statusProgress,
    AuditStatus.cmWaiting => context.palette.statusWaiting,
  };

  IconData get icon => switch (this) {
    AuditStatus.pending => Icons.schedule_rounded,
    AuditStatus.inProgress => Icons.autorenew_rounded,
    AuditStatus.cmWaiting => Icons.hourglass_top_rounded,
  };
}

extension AuditFrequencyLabel on AuditFrequency {
  String label(AppLocalizations l10n) => switch (this) {
    AuditFrequency.day => l10n.frequencyDay,
    AuditFrequency.week => l10n.frequencyWeek,
    AuditFrequency.month => l10n.frequencyMonth,
  };
}
