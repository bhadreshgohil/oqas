import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/localization/l10n.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/app_dates.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/audit_query.dart';
import '../../domain/audit_record.dart';
import '../audit_labels.dart';
import '../controllers/audit_controller.dart';
import '../widgets/audit_card.dart';
import '../widgets/audit_filters.dart';
import '../widgets/audit_summary.dart';

/// Landing page after sign-in: status totals, filters and the audit list.
class AuditStatusScreen extends ConsumerWidget {
  const AuditStatusScreen({required this.onOpenAudit, super.key});

  final ValueChanged<AuditRecord> onOpenAudit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final records = ref.watch(auditRecordsProvider);
    final result = ref.watch(auditResultProvider);
    final query = ref.watch(auditQueryProvider);
    final controller = ref.read(auditQueryProvider.notifier);
    void reload() => ref.invalidate(auditRecordsProvider);

    return AppSliverPage(
      onRefresh: () =>
          refreshQuietly(() => ref.refresh(auditRecordsProvider.future)),
      slivers: [
        AppSliverSection(
          index: 0,
          child: AppPageTitle(
            title: l10n.auditStatus,
            icon: Icons.manage_accounts_rounded,
            isLoading: records.isLoading,
            onRefresh: reload,
          ),
        ),
        const AppSliverSection(index: 2, child: AuditSummary()),
        const AppSliverSection(index: 4, child: AuditFilters()),
        AppListSection<AuditRecord, AuditColumn>(
          items: result?.items,
          total: result?.total ?? 0,
          error: records.isLoading ? null : records.error,
          filtered: query.activeFilters > 0,
          emptyTitle: l10n.noAudits,
          columns: _columns(l10n),
          cardBuilder: (context, record, i) => AuditCard(
            serial: i + 1,
            record: record,
            onTap: () => onOpenAudit(record),
          ),
          sort: query.sort,
          onSort: controller.toggleSort,
          onRowTap: onOpenAudit,
          onClearFilters: controller.clearFilters,
          onRetry: reload,
        ),
      ],
    );
  }

  List<AppTableColumn<AuditRecord, AuditColumn>> _columns(
    AppLocalizations l10n,
  ) => [
    AppTableColumn(
      label: l10n.serialNo,
      flex: 7,
      cell: (_, _, i) => Text('${i + 1}'),
    ),
    AppTableColumn(
      label: l10n.auditDate,
      flex: 12,
      sort: AuditColumn.date,
      cell: (_, r, _) => Text(
        AppDates.iso(r.date),
        style: const TextStyle(fontWeight: AppFontWeights.bold),
      ),
    ),
    AppTableColumn(
      label: l10n.proName,
      flex: 10,
      sort: AuditColumn.product,
      cell: (_, r, _) => Text(r.productName),
    ),
    AppTableColumn(
      label: l10n.lineName,
      flex: 11,
      sort: AuditColumn.line,
      cell: (_, r, _) => Text(r.lineName),
    ),
    AppTableColumn(
      label: l10n.checkListName,
      flex: 17,
      sort: AuditColumn.checklist,
      cell: (_, r, _) => Text(r.checklistName),
    ),
    AppTableColumn(
      label: l10n.shift,
      flex: 10,
      sort: AuditColumn.shift,
      cell: (_, r, _) => Text(r.shift),
    ),
    AppTableColumn(
      label: l10n.status,
      flex: 15,
      sort: AuditColumn.status,
      cell: (context, r, _) =>
          AppPill(r.status.label(l10n), color: r.status.color(context)),
    ),
    AppTableColumn(
      label: l10n.frequency,
      flex: 11,
      sort: AuditColumn.frequency,
      cell: (_, r, _) => Text(r.frequency.label(l10n)),
    ),
    AppTableColumn(
      label: l10n.actions,
      flex: 9,
      cell: (context, r, _) => AppPlayButton(
        tooltip: l10n.openInspection,
        onPressed: () => onOpenAudit(r),
      ),
    ),
  ];
}
