import 'package:flutter/material.dart';

import '../../../../core/localization/l10n.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/app_dates.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/audit_record.dart';
import '../audit_labels.dart';

/// One audit on narrow screens.
class AuditCard extends StatelessWidget {
  const AuditCard({
    required this.serial,
    required this.record,
    required this.onTap,
    super.key,
  });

  final int serial;
  final AuditRecord record;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: EdgeInsets.zero,
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.sm,
          AppSpacing.lg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '$serial. ${record.checklistName}',
                    style: context.text.bodyMedium!.copyWith(
                      fontWeight: AppFontWeights.bold,
                    ),
                  ),
                ),
                AppPlayButton(
                  tooltip: context.l10n.openInspection,
                  color: context.palette.accent,
                  onPressed: onTap,
                ),
              ],
            ),
            AuditFacts(record),
          ],
        ),
      ),
    ),
  );
}

/// Status, date, line, shift and frequency of an audit.
class AuditFacts extends StatelessWidget {
  const AuditFacts(this.record, {super.key});

  final AuditRecord record;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: AppSpacing.lg,
    runSpacing: AppSpacing.sm,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      AppPill(
        record.status.label(context.l10n),
        color: record.status.color(context),
      ),
      AppFact(Icons.event_rounded, AppDates.iso(record.date)),
      AppFact(
        Icons.precision_manufacturing_rounded,
        '${record.productName} · ${record.lineName}',
      ),
      AppFact(Icons.schedule_rounded, record.shift),
      AppFact(Icons.repeat_rounded, record.frequency.label(context.l10n)),
    ],
  );
}
