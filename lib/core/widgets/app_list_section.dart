import 'package:flutter/material.dart';

import '../localization/failure_message.dart';
import '../localization/l10n.dart';
import '../responsive/responsive.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_palette.dart';
import '../utils/sort_state.dart';
import 'app_card.dart';
import 'app_icon.dart';
import 'app_inline_error.dart';
import 'app_menu_button.dart';
import 'app_reveal.dart';
import 'app_skeleton.dart';
import 'app_sliver_cards.dart';
import 'app_sliver_table.dart';
import 'app_status_view.dart';

/// A searchable, sortable list as slivers: loading, error and empty states,
/// the record count, then a table on wide screens or cards on narrow ones.
class AppListSection<T, C> extends StatelessWidget {
  const AppListSection({
    required this.items,
    required this.total,
    required this.error,
    required this.filtered,
    required this.emptyTitle,
    required this.columns,
    required this.cardBuilder,
    required this.sort,
    required this.onSort,
    required this.onClearFilters,
    required this.onRetry,
    super.key,
    this.onRowTap,
  });

  /// Rows to show, or null while nothing has loaded yet.
  final List<T>? items;

  /// Number of rows before filtering.
  final int total;

  /// Set when the latest load failed. Rows from an earlier load stay visible.
  final Object? error;
  final bool filtered;
  final String emptyTitle;
  final List<AppTableColumn<T, C>> columns;
  final Widget Function(BuildContext context, T item, int index) cardBuilder;
  final SortState<C> sort;
  final ValueChanged<C> onSort;
  final VoidCallback onClearFilters;
  final VoidCallback onRetry;
  final ValueChanged<T>? onRowTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final items = this.items;
    final error = this.error;
    final message = error == null ? null : failureMessage(l10n, error);

    if (items == null) {
      return SliverToBoxAdapter(
        child: AppReveal(
          index: 6,
          child: AppCard(
            padding: EdgeInsets.zero,
            child: message == null
                ? const AppSkeletonList()
                : AppErrorView(
                    title: l10n.loadFailed,
                    message: message,
                    onAction: onRetry,
                  ),
          ),
        ),
      );
    }

    final wide = context.screenSize == ScreenSize.expanded;
    return SliverMainAxisGroup(
      slivers: [
        if (message != null)
          SliverPadding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            sliver: SliverToBoxAdapter(child: AppInlineError(message)),
          ),
        if (items.isEmpty)
          SliverToBoxAdapter(
            child: AppCard(
              padding: EdgeInsets.zero,
              child: AppEmptyView(
                icon: Icons.search_off_rounded,
                title: emptyTitle,
                message: filtered ? l10n.noMatchesHelp : l10n.nothingYetHelp,
                actionLabel: l10n.clearFilters,
                onAction: filtered ? onClearFilters : null,
              ),
            ),
          )
        else ...[
          SliverToBoxAdapter(
            child: _ResultsBar(
              count: items.length,
              total: total,
              // Table headers already sort on wide screens.
              trailing: wide
                  ? null
                  : _SortMenu(columns: columns, sort: sort, onSort: onSort),
            ),
          ),
          if (wide)
            AppSliverTable(
              columns: columns,
              items: items,
              sort: sort,
              onSort: onSort,
              onRowTap: onRowTap,
            )
          else
            AppSliverCards(
              replayKey: sort,
              itemCount: items.length,
              itemBuilder: (context, i) => cardBuilder(context, items[i], i),
            ),
        ],
      ],
    );
  }
}

class _ResultsBar extends StatelessWidget {
  const _ResultsBar({
    required this.count,
    required this.total,
    required this.trailing,
  });

  final int count;
  final int total;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(AppSpacing.xs, 0, 0, AppSpacing.sm),
    child: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 36),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              liveRegion: true,
              child: Text(
                count == total
                    ? context.l10n.recordCount(total)
                    : context.l10n.filteredCount(count, total),
                style: context.text.bodySmall!.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ),
          ),
          if (trailing != null)
            Expanded(
              child: Align(alignment: Alignment.centerRight, child: trailing),
            ),
        ],
      ),
    ),
  );
}

/// Stands in for the sortable table header on narrow screens.
class _SortMenu<T, C> extends StatelessWidget {
  const _SortMenu({
    required this.columns,
    required this.sort,
    required this.onSort,
  });

  final List<AppTableColumn<T, C>> columns;
  final SortState<C> sort;
  final ValueChanged<C> onSort;

  @override
  Widget build(BuildContext context) {
    final arrow = sort.ascending
        ? Icons.arrow_upward_rounded
        : Icons.arrow_downward_rounded;
    final active = columns
        .where((c) => c.sort != null && c.sort == sort.column)
        .firstOrNull;
    return AppMenuButton(
      tooltip: context.l10n.sortBy,
      items: [
        for (final column in columns)
          if (column.sort case final key?)
            AppMenuItem(
              label: column.label,
              selected: column == active,
              icon: column == active ? arrow : Icons.unfold_more_rounded,
              onSelected: () => onSort(key),
            ),
      ],
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(
            active == null ? Icons.swap_vert_rounded : arrow,
            scale: 0.85,
            color: context.palette.accent,
          ),
          const SizedBox(width: AppSpacing.xs),
          Flexible(
            child: Text(
              active?.label ?? context.l10n.sortBy,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.text.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
