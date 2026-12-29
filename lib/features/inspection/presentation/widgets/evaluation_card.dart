import 'package:flutter/material.dart';

import '../../../../core/localization/failure_message.dart';
import '../../../../core/localization/l10n.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/inspection_item.dart';
import '../../domain/inspection_progress.dart';
import '../controllers/checkpoint_controller.dart';
import '../decision_labels.dart';
import 'defect_image_field.dart';
import 'inspection_card.dart';

/// Form for the inspector's verdict. Choosing a decision saves it.
class EvaluationCard extends StatelessWidget {
  const EvaluationCard({
    required this.item,
    required this.draft,
    required this.saved,
    required this.state,
    required this.hasCamera,
    required this.onChanged,
    required this.onPickImage,
    required this.onDecide,
    super.key,
  });

  final InspectionItem item;
  final CheckDraft draft;

  /// Decision recorded earlier, if any.
  final CheckDecision? saved;
  final CheckpointState state;
  final bool hasCamera;
  final ValueChanged<CheckDraft> onChanged;
  final void Function({required bool camera}) onPickImage;
  final ValueChanged<CheckDecision> onDecide;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final compact = context.screenSize == ScreenSize.compact;
    final missing = switch (state.rejected) {
      null => const <CheckField>{},
      final decision => draft.missingFor(decision),
    };
    return AppCard(
      padding: EdgeInsets.all(compact ? AppSpacing.lg : AppSpacing.xl),
      child: Theme(
        data: AppTheme.outlinedFields(context.theme),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.lg,
          children: [
            AppHeader(
              title: l10n.evaluationEntry,
              gap: AppSpacing.sm,
              titleStyle: context.text.titleLarge,
              leading: AppIcon(
                Icons.edit_note_rounded,
                scale: 1.2,
                color: context.palette.accent,
              ),
              trailing: AppPill(
                l10n.liveEntry,
                color: context.palette.statusSuccess,
              ),
            ),
            const AppDivider(),
            AppFieldLabel(label: l10n.specifications, child: _Limits(item)),
            AppDropdown<int>(
              label: l10n.score,
              required: true,
              hint: l10n.selectScore,
              value: draft.score,
              items: inspectionScores,
              itemLabel: (score) => '$score',
              errorText: missing.contains(CheckField.score)
                  ? l10n.scoreRequired
                  : null,
              onChanged: (score) => onChanged(draft.copyWith(score: score)),
            ),
            DefectImageField(
              image: draft.defectImage,
              problem: state.imageProblem,
              hasCamera: hasCamera,
              onPick: onPickImage,
              onRemove: () =>
                  onChanged(draft.copyWith(defectImage: () => null)),
            ),
            AppInsetPanel(
              tint: context.colors.error,
              child: _Remarks(
                initial: draft.remarks,
                missing: missing.contains(CheckField.remarks),
                onChanged: (text) => onChanged(draft.copyWith(remarks: text)),
              ),
            ),
            if (state.failure != null)
              AppInlineError(failureMessage(l10n, state.failure)),
            AppFieldLabel(
              label: l10n.decision,
              required: true,
              child: Row(
                spacing: AppSpacing.sm,
                children: [
                  for (final decision in CheckDecision.values)
                    Expanded(
                      child: AppButton(
                        label: decision.label(l10n),
                        icon: decision.icon,
                        variant: AppButtonVariant.tinted,
                        foreground: decision.color(context),
                        selected: saved == decision,
                        isLoading: state.saving == decision,
                        expand: true,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xs,
                        ),
                        onPressed: state.isBusy
                            ? null
                            : () => onDecide(decision),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Limits extends StatelessWidget {
  const _Limits(this.item);

  final InspectionItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final divider = context.palette.divider;
    final style = context.text.bodySmall!;
    Widget cell(String text, TextStyle style) => Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Text(text, textAlign: TextAlign.center, style: style),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Table(
        border: TableBorder.all(
          color: divider,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        children: [
          TableRow(
            decoration: BoxDecoration(color: context.palette.mutedFill),
            children: [
              for (final label in [l10n.lsl, l10n.usl, l10n.tgt])
                cell(label, style.copyWith(fontWeight: AppFontWeights.bold)),
            ],
          ),
          TableRow(
            children: [
              for (final value in [
                item.lowerLimit,
                item.upperLimit,
                item.target,
              ])
                cell(formatLimit(value), style),
            ],
          ),
        ],
      ),
    );
  }
}

/// Keeps its own text while the user types; [initial] is read once.
class _Remarks extends StatefulWidget {
  const _Remarks({
    required this.initial,
    required this.missing,
    required this.onChanged,
  });

  final String initial;
  final bool missing;
  final ValueChanged<String> onChanged;

  @override
  State<_Remarks> createState() => _RemarksState();
}

class _RemarksState extends State<_Remarks> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AppFieldLabel(
    label: context.l10n.remarks,
    required: true,
    child: AppTextField(
      hint: context.l10n.remarksHint,
      controller: _controller,
      height: AppSizes.compactFieldHeight,
      lines: 2,
      keyboardType: TextInputType.multiline,
      helperText: context.l10n.remarksHelp,
      errorText: widget.missing ? context.l10n.remarksRequired : null,
      onChanged: widget.onChanged,
    ),
  );
}
