import 'package:flutter/material.dart';

import 'app_reveal.dart';

/// Lazy sliver list whose rows animate in the first time they are reached.
///
/// The first screenful is staggered; rows met later while scrolling appear
/// without delay, and rows already seen do not animate again. Change
/// [replayKey] to start over, for example after sorting.
class AppRevealSliverList extends StatefulWidget {
  const AppRevealSliverList({
    required this.itemCount,
    required this.itemBuilder,
    super.key,
    this.replayKey,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final Object? replayKey;

  @override
  State<AppRevealSliverList> createState() => _AppRevealSliverListState();
}

class _AppRevealSliverListState extends State<AppRevealSliverList> {
  int _furthest = -1;
  bool _firstScreenful = true;

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void didUpdateWidget(AppRevealSliverList old) {
    super.didUpdateWidget(old);
    if (old.replayKey != widget.replayKey) _start();
  }

  void _start() {
    _furthest = -1;
    _firstScreenful = true;
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _firstScreenful = false,
    );
  }

  @override
  Widget build(BuildContext context) => SliverList.builder(
    itemCount: widget.itemCount,
    itemBuilder: (context, i) {
      final isNew = i > _furthest;
      if (isNew) _furthest = i;
      return AppReveal(
        key: ValueKey((widget.replayKey, i)),
        enabled: isNew,
        index: _firstScreenful ? i : 0,
        child: widget.itemBuilder(context, i),
      );
    },
  );
}
