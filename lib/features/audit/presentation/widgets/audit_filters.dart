import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/localization/l10n.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/audit_record.dart';
import '../audit_labels.dart';
import '../controllers/audit_controller.dart';

/// Audit search fields. Results update as the user types.
class AuditFilters extends ConsumerWidget {
  const AuditFilters({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final query = ref.watch(auditQueryProvider);
    final suggestions = ref.watch(auditSuggestionsProvider);
    final controller = ref.read(auditQueryProvider.notifier);

    return AppFilterPanel(
      activeCount: query.activeFilters,
      onClear: controller.clearFilters,
      fields: [
        AppDateField(
          label: l10n.searchAuditDate,
          value: query.date,
          onChanged: controller.setDate,
        ),
        AppSuggestField(
          label: l10n.searchLine,
          hint: '${l10n.searchLine}…',
          value: query.line,
          options: suggestions.lines,
          onChanged: controller.setLine,
        ),
        AppSuggestField(
          label: l10n.searchCheckList,
          hint: '${l10n.searchCheckList}…',
          value: query.checklist,
          options: suggestions.checklists,
          onChanged: controller.setChecklist,
        ),
        AppDropdown<AuditStatus?>(
          label: l10n.searchStatus,
          hint: l10n.allStatuses,
          value: query.status,
          items: const [null, ...AuditStatus.values],
          itemLabel: (s) => s?.label(l10n) ?? l10n.allStatuses,
          onChanged: controller.setStatus,
        ),
      ],
    );
  }
}
