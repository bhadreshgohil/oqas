import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/localization/failure_message.dart';
import '../../../../core/localization/l10n.dart';
import '../../../../core/media/image_source_picker.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_effects.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../audit/presentation/controllers/audit_controller.dart';
import '../../domain/inspection_item.dart';
import '../../domain/inspection_progress.dart';
import '../controllers/checkpoint_controller.dart';
import '../controllers/inspection_controller.dart';
import '../controllers/inspection_progress_controller.dart';
import '../widgets/checkpoint_card.dart';
import '../widgets/checkpoint_facts.dart';
import '../widgets/checkpoint_header.dart';
import '../widgets/evaluation_card.dart';
import '../widgets/inspection_summary.dart';

/// Walks the inspector through a checklist, one checkpoint at a time.
class CheckpointScreen extends ConsumerStatefulWidget {
  const CheckpointScreen({
    required this.auditId,
    required this.onExit,
    required this.onHome,
    super.key,
  });

  final int auditId;

  /// Called after the inspection was put on hold or aborted.
  final VoidCallback onExit;
  final VoidCallback onHome;

  @override
  ConsumerState<CheckpointScreen> createState() => _CheckpointScreenState();
}

class _CheckpointScreenState extends ConsumerState<CheckpointScreen> {
  final _bodyKey = GlobalKey();

  CheckpointController get _controller =>
      ref.read(checkpointProvider(widget.auditId).notifier);

  /// Brings the top of a newly shown checkpoint back into view.
  void _revealBody() => WidgetsBinding.instance.addPostFrameCallback((_) {
    final body = _bodyKey.currentContext;
    if (body == null || !body.mounted) return;
    Scrollable.ensureVisible(
      body,
      duration: MediaQuery.disableAnimationsOf(body)
          ? Duration.zero
          : AppMotion.medium,
      curve: AppMotion.enter,
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart,
    );
  });

  Future<void> _hold() async {
    if (await _controller.hold() && mounted) widget.onExit();
  }

  Future<void> _abort() async {
    final l10n = context.l10n;
    final confirmed = await AppDialog.confirm(
      context,
      title: l10n.abortTitle,
      message: l10n.abortHelp,
      confirmLabel: l10n.abort,
      cancelLabel: l10n.keepInspecting,
    );
    if (!confirmed || !mounted) return;
    if (await _controller.abort() && mounted) widget.onExit();
  }

  @override
  Widget build(BuildContext context) {
    final itemsProvider = inspectionItemsProvider(widget.auditId);
    final progressProvider = inspectionProgressProvider(widget.auditId);
    final itemsState = ref.watch(itemsProvider);
    final progressState = ref.watch(progressProvider);
    final state = ref.watch(checkpointProvider(widget.auditId));
    final audit = ref.watch(auditByIdProvider(widget.auditId));

    final items = itemsState.value;
    final progress = progressState.value;
    final ready = items != null && progress != null;
    final index = ready ? state.currentIndex(items, progress) : null;

    ref.listen(
      checkpointProvider(widget.auditId).select((s) => (s.position, s.saving)),
      (before, now) {
        if (before != now && now.$2 == null) _revealBody();
      },
    );

    return AppSliverPage(
      showBackToTop: false,
      onRefresh: () => refreshQuietly(() async {
        ref
          ..invalidate(itemsProvider)
          ..invalidate(progressProvider);
        return Future.wait([
          ref.read(itemsProvider.future),
          ref.read(progressProvider.future),
        ]);
      }),
      slivers: [
        AppSliverSection(
          index: 0,
          child: CheckpointHeader(
            index: index,
            total: items?.length ?? 0,
            done: progress?.results.length ?? 0,
            onPrevious: index == null || index == 0 || state.isBusy
                ? null
                : () => _controller.goTo(index - 1),
            onNext:
                index == null ||
                    index == items!.length - 1 ||
                    state.isBusy ||
                    !progress!.results.containsKey(items[index].id)
                ? null
                : () => _controller.goTo(index + 1),
            onHold: index == null || state.isBusy ? null : _hold,
            onAbort: !ready || state.isBusy ? null : _abort,
            onHome: widget.onHome,
          ),
        ),
        if (audit != null)
          AppSliverSection(index: 2, child: CheckpointFacts(audit)),
        AppSliverSection(
          index: 4,
          child: KeyedSubtree(
            key: _bodyKey,
            child: ready
                ? _body(items, progress, state, index)
                : _loading(itemsState.error ?? progressState.error),
          ),
        ),
      ],
    );
  }

  Widget _loading(Object? error) => AppCard(
    padding: EdgeInsets.zero,
    child: error == null
        ? const AppSkeletonList()
        : AppErrorView(
            title: context.l10n.loadFailed,
            message: failureMessage(context.l10n, error),
            onAction: () => ref
              ..invalidate(inspectionItemsProvider(widget.auditId))
              ..invalidate(inspectionProgressProvider(widget.auditId)),
          ),
  );

  Widget _body(
    List<InspectionItem> items,
    InspectionProgress progress,
    CheckpointState state,
    int? index,
  ) {
    if (items.isEmpty) {
      return AppCard(child: AppEmptyView(title: context.l10n.noItems));
    }
    return AnimatedSwitcher(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : AppMotion.medium,
      switchInCurve: AppMotion.enter,
      layoutBuilder: (current, previous) => Stack(
        alignment: Alignment.topCenter,
        children: [
          // Only the new checkpoint decides the height and takes taps.
          for (final old in previous)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: IgnorePointer(child: ExcludeSemantics(child: old)),
            ),
          ?current,
        ],
      ),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: animation.drive(
            Tween(begin: const Offset(0.04, 0), end: Offset.zero),
          ),
          child: child,
        ),
      ),
      child: index == null
          ? InspectionSummary(
              key: const ValueKey('summary'),
              progress: progress,
              onReview: () => _controller.goTo(0),
              onHome: widget.onHome,
            )
          : _Checkpoint(
              key: ValueKey(items[index].id),
              auditId: widget.auditId,
              item: items[index],
              progress: progress,
              state: state,
            ),
    );
  }
}

/// The question and its form: side by side when there is room.
class _Checkpoint extends ConsumerWidget {
  const _Checkpoint({
    required this.auditId,
    required this.item,
    required this.progress,
    required this.state,
    super.key,
  });

  static const double _sideBySide = 960;

  final int auditId;
  final InspectionItem item;
  final InspectionProgress progress;
  final CheckpointState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(checkpointProvider(auditId).notifier);
    final draft = state.draftOf(item, progress);
    final question = CheckpointCard(item);
    final form = EvaluationCard(
      item: item,
      draft: draft,
      saved: progress.results[item.id]?.decision,
      state: state,
      hasCamera: ref.watch(imageSourcePickerProvider).hasCamera,
      onChanged: (draft) => controller.edit(item.id, draft),
      onPickImage: ({required camera}) => controller.attachImage(
        item.id,
        () => ref.read(checkpointProvider(auditId)).draftOf(item, progress),
        camera: camera,
      ),
      onDecide: (decision) => controller.decide(item.id, draft, decision),
    );
    return LayoutBuilder(
      builder: (context, constraints) => constraints.maxWidth < _sideBySide
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.lg,
              children: [question, form],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xl,
              children: [
                Expanded(flex: 2, child: question),
                Expanded(child: form),
              ],
            ),
    );
  }
}
