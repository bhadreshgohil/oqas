import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/localization/l10n.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../audit/presentation/controllers/audit_controller.dart';
import '../../../audit/presentation/widgets/audit_card.dart';
import '../../domain/inspection_item.dart';
import '../../domain/inspection_progress.dart';
import '../controllers/inspection_controller.dart';
import '../controllers/inspection_progress_controller.dart';
import '../widgets/inspection_card.dart';

/// Checklist of one audit, opened from the audit list.
class InspectionScreen extends ConsumerWidget {
  const InspectionScreen({
    required this.auditId,
    required this.onBack,
    required this.onStart,
    super.key,
  });

  final int auditId;
  final VoidCallback onBack;

  /// Opens the checkpoints, whether starting, resuming or reviewing.
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final provider = inspectionItemsProvider(auditId);
    final items = ref.watch(provider);
    final progress = ref.watch(inspectionProgressProvider(auditId)).value;
    final audit = ref.watch(auditByIdProvider(auditId));
    final query = ref.watch(inspectionQueryProvider);
    final controller = ref.read(inspectionQueryProvider.notifier);
    final compact = context.screenSize == ScreenSize.compact;
    final all = items.value;
    void reload() => ref.invalidate(provider);

    return AppSliverPage(
      onRefresh: () => refreshQuietly(() => ref.refresh(provider.future)),
      bottomBar: Flex(
        direction: compact ? Axis.vertical : Axis.horizontal,
        mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
        spacing: AppSpacing.md,
        children: [
          AppButton(
            label: _startLabel(l10n, all?.length ?? 0, progress),
            icon: Icons.play_arrow_rounded,
            height: 46,
            expand: compact,
            onPressed: all == null || all.isEmpty ? null : onStart,
          ),
          if (progress?.onHold ?? false)
            AppPill(l10n.onHold, color: context.palette.statusPending),
        ],
      ),
      slivers: [
        AppSliverSection(
          index: 0,
          child: AppPageTitle(
            title: l10n.lineInspectionDetails,
            icon: Icons.manage_accounts_rounded,
            isLoading: items.isLoading,
            onRefresh: reload,
            onBack: onBack,
            details: audit == null ? null : AuditFacts(audit),
          ),
        ),
        AppSliverSection(
          index: 2,
          child: AppFilterPanel(
            activeCount: query.activeFilters,
            onClear: controller.clearFilters,
            fields: [
              AppSuggestField(
                label: l10n.searchInspItem,
                hint: '${l10n.searchInspItem}…',
                value: query.name,
                onChanged: controller.setName,
              ),
              AppSuggestField(
                label: l10n.searchSpec,
                hint: '${l10n.searchSpec}…',
                value: query.spec,
                onChanged: controller.setSpec,
              ),
            ],
          ),
        ),
        AppListSection<InspectionItem, InspectionColumn>(
          items: all == null ? null : query.applyTo(all),
          total: all?.length ?? 0,
          error: items.isLoading ? null : items.error,
          filtered: query.activeFilters > 0,
          emptyTitle: l10n.noItems,
          columns: _columns(l10n),
          cardBuilder: (context, item, _) => InspectionCard(item),
          sort: query.sort,
          onSort: controller.toggleSort,
          onClearFilters: controller.clearFilters,
          onRetry: reload,
        ),
      ],
    );
  }

  String _startLabel(
    AppLocalizations l10n,
    int total,
    InspectionProgress? progress,
  ) {
    final done = progress?.results.length ?? 0;
    if (done == 0) return l10n.startInspection;
    if (done >= total) return l10n.viewResults;
    return '${l10n.resumeInspection} ($done/$total)';
  }

  List<AppTableColumn<InspectionItem, InspectionColumn>> _columns(
    AppLocalizations l10n,
  ) {
    const start = Alignment.centerLeft;
    AppTableColumn<InspectionItem, InspectionColumn> limit(
      String label,
      InspectionColumn sort,
      num? Function(InspectionItem) of,
    ) => AppTableColumn(
      label: label,
      flex: 8,
      sort: sort,
      cell: (_, item, _) => Text(formatLimit(of(item))),
    );

    return [
      AppTableColumn(
        label: l10n.serialNo,
        flex: 7,
        cell: (_, item, _) => Text('${item.number}'),
      ),
      AppTableColumn(
        label: l10n.inspItem,
        flex: 36,
        alignment: start,
        sort: InspectionColumn.name,
        cell: (_, item, _) => Text(
          item.name,
          style: const TextStyle(fontWeight: AppFontWeights.bold),
        ),
      ),
      AppTableColumn(
        label: l10n.inspMethod,
        flex: 19,
        alignment: start,
        sort: InspectionColumn.method,
        cell: (_, item, _) => Text(item.method),
      ),
      AppTableColumn(
        label: l10n.spec,
        flex: 27,
        alignment: start,
        sort: InspectionColumn.spec,
        cell: (_, item, _) => Text(item.spec),
      ),
      limit(l10n.lsl, InspectionColumn.lowerLimit, (i) => i.lowerLimit),
      limit(l10n.usl, InspectionColumn.upperLimit, (i) => i.upperLimit),
      limit(l10n.tgt, InspectionColumn.target, (i) => i.target),
    ];
  }
}
