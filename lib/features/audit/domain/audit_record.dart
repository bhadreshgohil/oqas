import 'package:flutter/foundation.dart';

enum AuditStatus { pending, inProgress, cmWaiting }

enum AuditFrequency { day, week, month }

@immutable
class AuditRecord {
  const AuditRecord({
    required this.id,
    required this.date,
    required this.productName,
    required this.lineName,
    required this.checklistName,
    required this.shift,
    required this.status,
    required this.frequency,
  });

  final int id;
  final DateTime date;
  final String productName;
  final String lineName;
  final String checklistName;
  final String shift;
  final AuditStatus status;
  final AuditFrequency frequency;
}
