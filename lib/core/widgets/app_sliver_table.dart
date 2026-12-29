import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';
import '../theme/app_effects.dart';
import '../theme/app_palette.dart';
import '../theme/app_typography.dart';
import '../utils/sort_state.dart';
import 'app_icon.dart';
import 'app_reveal_list.dart';

class AppTableColumn<T, C> {
  const AppTableColumn({
    required this.label,
    required this.flex,
    required this.cell,
    this.sort,
    this.alignment = Alignment.center,
  });

  final String label;
  final int flex;
  final Widget Function(BuildContext context, T item, int index) cell;

  /// Makes the column sortable by this value.
  final C? sort;
  final Alignment alignment;

  TextAlign get textAlign =>
      alignment.x < 0 ? TextAlign.start : TextAlign.center;
}

/// Table card for a `CustomScrollView`. Rows are built as they scroll into
/// view, and the header stays pinned until the last row has passed.
class AppSliverTable<T, C> extends StatelessWidget {
  const AppSliverTable({
    required this.columns,
    required this.items,
    required this.sort,
    required this.onSort,
    super.key,
    this.onRowTap,
  });

  final List<AppTableColumn<T, C>> columns;
  final List<T> items;
  final SortState<C> sort;
  final ValueChanged<C> onSort;
  final ValueChanged<T>? onRowTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.lg);
    return DecoratedSliver(
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: radius,
        boxShadow: AppShadows.card,
      ),
      sliver: DecoratedSliver(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: radius,
          border: Border.all(color: context.palette.divider),
        ),
        sliver: SliverMainAxisGroup(
          slivers: [
            SliverPersistentHeader(
              pinned: true,
              delegate: _HeaderDelegate(
                height: _headerHeight(context),
                child: _Header(columns: columns, sort: sort, onSort: onSort),
              ),
            ),
            AppRevealSliverList(
              replayKey: sort,
              itemCount: items.length,
              itemBuilder: (context, i) => _Row(
                columns: columns,
                item: items[i],
                index: i,
                last: i == items.length - 1,
                onTap: onRowTap,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Room for two lines of label at the user's text size.
  static double _headerHeight(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(_Header.fontSize) * 1.35 * 2 + 20;
}

class _HeaderDelegate extends SliverPersistentHeaderDelegate {
  const _HeaderDelegate({required this.height, required this.child});

  final double height;
  final Widget child;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) =>
      child;

  @override
  bool shouldRebuild(_HeaderDelegate old) =>
      old.height != height || old.child != child;
}

class _Header<T, C> extends StatelessWidget {
  const _Header({
    required this.columns,
    required this.sort,
    required this.onSort,
  });

  static const double fontSize = AppFontSizes.caption + 1;

  final List<AppTableColumn<T, C>> columns;
  final SortState<C> sort;
  final ValueChanged<C> onSort;

  @override
  Widget build(BuildContext context) {
    const corners = BorderRadius.vertical(top: Radius.circular(AppRadius.lg));
    final divider = context.palette.divider;
    // The page colour fills the corners, hiding rows that scroll beneath.
    return ColoredBox(
      color: context.theme.scaffoldBackgroundColor,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.palette.subtleFill,
          borderRadius: corners,
          border: Border.all(color: divider),
        ),
        child: ClipRRect(
          borderRadius: corners,
          child: Material(
            type: MaterialType.transparency,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final column in columns)
                  Expanded(flex: column.flex, child: _cell(context, column)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _cell(BuildContext context, AppTableColumn<T, C> column) {
    final key = column.sort;
    final content = Padding(
      padding: _cellPadding,
      child: Align(
        alignment: column.alignment,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                column.label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: column.textAlign,
                style: context.text.bodySmall!.copyWith(
                  fontSize: fontSize,
                  height: 1.2,
                  fontWeight: AppFontWeights.bold,
                ),
              ),
            ),
            if (key != null) ...[
              const SizedBox(width: 2),
              _SortMark(active: sort.column == key, ascending: sort.ascending),
            ],
          ],
        ),
      ),
    );
    if (key == null) return content;
    return Semantics(
      button: true,
      child: InkWell(onTap: () => onSort(key), child: content),
    );
  }
}

const EdgeInsets _cellPadding = EdgeInsets.symmetric(horizontal: 10);

/// Double arrow when unsorted, otherwise one arrow that flips.
class _SortMark extends StatelessWidget {
  const _SortMark({required this.active, required this.ascending});

  final bool active;
  final bool ascending;

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: AppMotion.fast,
    transitionBuilder: (child, animation) =>
        ScaleTransition(scale: animation, child: child),
    child: active
        ? AnimatedRotation(
            key: const ValueKey(true),
            turns: ascending ? 0 : 0.5,
            duration: AppMotion.medium,
            child: AppIcon(
              Icons.arrow_upward_rounded,
              size: AppIconSize.small,
              color: context.palette.accent,
            ),
          )
        : AppIcon(
            Icons.unfold_more_rounded,
            key: const ValueKey(false),
            size: AppIconSize.small,
            color: context.palette.fieldHint,
          ),
  );
}

class _Row<T, C> extends StatelessWidget {
  const _Row({
    required this.columns,
    required this.item,
    required this.index,
    required this.last,
    required this.onTap,
  });

  final List<AppTableColumn<T, C>> columns;
  final T item;
  final int index;
  final bool last;
  final ValueChanged<T>? onTap;

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    child: InkWell(
      // An empty callback still gives rows their hover highlight.
      onTap: () => onTap?.call(item),
      mouseCursor: onTap == null ? SystemMouseCursors.basic : null,
      excludeFromSemantics: onTap == null,
      hoverColor: context.palette.mutedFill,
      borderRadius: last
          ? const BorderRadius.vertical(bottom: Radius.circular(AppRadius.lg))
          : null,
      child: Container(
        constraints: const BoxConstraints(minHeight: AppSizes.tableRowHeight),
        decoration: last
            ? null
            : BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: context.palette.divider),
                ),
              ),
        child: Row(
          children: [
            for (final column in columns)
              Expanded(
                flex: column.flex,
                child: Padding(
                  padding:
                      _cellPadding + const EdgeInsets.symmetric(vertical: 8),
                  child: Align(
                    alignment: column.alignment,
                    heightFactor: 1,
                    child: DefaultTextStyle.merge(
                      style: context.text.bodySmall,
                      textAlign: column.textAlign,
                      child: column.cell(context, item, index),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
