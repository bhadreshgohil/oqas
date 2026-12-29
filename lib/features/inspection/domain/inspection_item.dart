import 'package:flutter/foundation.dart';

import '../../../core/utils/search_text.dart';
import '../../../core/utils/sort_state.dart';

/// One question on an audit checklist.
@immutable
class InspectionItem {
  const InspectionItem({
    required this.id,
    required this.number,
    required this.name,
    required this.method,
    required this.spec,
    this.lowerLimit,
    this.upperLimit,
    this.target,
    this.referenceImages = const [],
  });

  final int id;

  /// Number printed on the checklist. Not unique and not in list order.
  final int number;
  final String name;

  /// How to inspect: a tool, document or technique.
  final String method;
  final String spec;
  final num? lowerLimit;
  final num? upperLimit;
  final num? target;

  /// Pictures that show what to look for.
  final List<ReferenceImage> referenceImages;
}

@immutable
class ReferenceImage {
  const ReferenceImage({required this.label, this.url});

  final String label;

  /// Null when the picture has not been uploaded yet.
  final String? url;
}

enum InspectionColumn { name, method, spec, lowerLimit, upperLimit, target }

@immutable
class InspectionQuery {
  const InspectionQuery({
    this.name = '',
    this.spec = '',
    this.sort = const SortState(),
  });

  final String name;
  final String spec;
  final SortState<InspectionColumn> sort;

  int get activeFilters =>
      [name, spec].where((text) => text.trim().isNotEmpty).length;

  InspectionQuery copyWith({
    String? name,
    String? spec,
    SortState<InspectionColumn>? sort,
  }) => InspectionQuery(
    name: name ?? this.name,
    spec: spec ?? this.spec,
    sort: sort ?? this.sort,
  );

  List<InspectionItem> applyTo(List<InspectionItem> items) => sort.apply(
    items
        .where(
          (item) =>
              SearchText.contains(item.name, name) &&
              SearchText.contains(item.spec, spec),
        )
        .toList(),
    _compare,
  );

  static int _compare(
    InspectionItem a,
    InspectionItem b,
    InspectionColumn column,
  ) => switch (column) {
    InspectionColumn.name => _text(a.name, b.name),
    InspectionColumn.method => _text(a.method, b.method),
    InspectionColumn.spec => _text(a.spec, b.spec),
    InspectionColumn.lowerLimit => _number(a.lowerLimit, b.lowerLimit),
    InspectionColumn.upperLimit => _number(a.upperLimit, b.upperLimit),
    InspectionColumn.target => _number(a.target, b.target),
  };

  static int _text(String a, String b) =>
      a.toLowerCase().compareTo(b.toLowerCase());

  /// Missing limits count as larger than any value.
  static int _number(num? a, num? b) =>
      (a ?? double.infinity).compareTo(b ?? double.infinity);
}
