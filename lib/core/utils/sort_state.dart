import 'package:flutter/foundation.dart';

/// Which column [C] a list is sorted by, if any.
@immutable
class SortState<C> {
  const SortState({this.column, this.ascending = true});

  /// `null` keeps the order the rows arrived in.
  final C? column;
  final bool ascending;

  /// Cycles a column through ascending, descending and unsorted.
  SortState<C> toggled(C next) {
    if (next != column) return SortState(column: next);
    return ascending
        ? SortState(column: next, ascending: false)
        : const SortState();
  }

  /// Sorted copy of [rows]. Equal rows keep their order.
  List<R> apply<R>(List<R> rows, int Function(R a, R b, C column) compare) {
    final column = this.column;
    if (column == null) return rows;
    final indexed = rows.indexed.toList()
      ..sort((a, b) {
        final order = ascending
            ? compare(a.$2, b.$2, column)
            : compare(b.$2, a.$2, column);
        return order != 0 ? order : a.$1.compareTo(b.$1);
      });
    return [for (final (_, row) in indexed) row];
  }

  @override
  bool operator ==(Object other) =>
      other is SortState<C> &&
      other.column == column &&
      other.ascending == ascending;

  @override
  int get hashCode => Object.hash(column, ascending);
}
