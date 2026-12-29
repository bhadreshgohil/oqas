import '../domain/audit_record.dart';
import 'audit_data_source.dart';

/// Sample audits so the page can be tried without a server.
/// Never used in release builds; see `auditDataSourceProvider`.
class DemoAuditDataSource implements AuditDataSource {
  const DemoAuditDataSource();

  static const Duration _latency = Duration(milliseconds: 900);

  @override
  Future<List<AuditRecord>> fetchAudits() async {
    await Future<void>.delayed(_latency);
    return [for (final (i, row) in _rows.indexed) _parse(i + 1, row)];
  }

  /// Rows read `MMdd line shift [flags]`. Flags: P pending, C CM waiting,
  /// E weekly ESD audit, M monthly line audit.
  static AuditRecord _parse(int id, String row) {
    final parts = row.split(' ');
    final flags = parts.length > 3 ? parts[3] : '';
    final (checklist, frequency) = switch (flags) {
      final f when f.contains('E') => ('ESD Audit', AuditFrequency.week),
      final f when f.contains('M') => (
        'Monthly Line Audit',
        AuditFrequency.month,
      ),
      _ => ('Daily Process Audit', AuditFrequency.day),
    };
    return AuditRecord(
      id: id,
      date: DateTime(
        2026,
        int.parse(parts[0].substring(0, 2)),
        int.parse(parts[0].substring(2)),
      ),
      productName: 'TV',
      lineName: parts[1],
      checklistName: checklist,
      shift: 'Shift No ${parts[2]}',
      status: flags.contains('P')
          ? AuditStatus.pending
          : flags.contains('C')
          ? AuditStatus.cmWaiting
          : AuditStatus.inProgress,
      frequency: frequency,
    );
  }

  static const List<String> _rows = [
    '1228 L02 1 P',
    '1223 L01 1',
    '1223 PL2 1 E',
    '1223 PL1 1',
    '1223 PL3 1 C',
    '1223 PL1 2',
    '1221 PL2 1',
    '1221 PL1 1',
    '1221 L01 1',
    '1221 PL2 2',
    '1221 PL1 2',
    '1217 L02 1',
    '1216 L02 1 C',
    '1216 PL2 1',
    '1216 PL2 1 EC',
    '1216 PL2 1',
    '1215 PL1 1',
    '1216 L02 1',
    '1210 PL2 1',
    '1207 L01 1',
    '1207 PL1 2',
    '1206 PL1 2',
    '1204 L01 1',
    '1202 PL2 1 EC',
    '1202 PL2 1',
    '1201 PL1 1',
    '1201 L01 1',
    '1130 PL3 1',
    '1124 PL3 1',
    '1124 PL2 1',
    '1123 PL1 1',
    '1029 L02 1',
    '1029 PL2 2',
    '1029 PL1 2',
    '1029 PL2 1',
    '1028 PL1 2',
    '1028 L02 1',
    '1027 PL1 1',
    '1027 PL1 2',
    '1024 PL3 1',
    '1023 PL1 1',
    '1023 L02 2',
    '1023 PL2 2',
    '1023 L01 1',
    '1023 PL1 2',
    '1023 L02 1',
    '1022 PL1 2',
    '1016 L02 2',
    '1014 L02 2',
    '1009 PL2 1',
    '1008 L01 1',
    '0929 PL1 1',
    '0924 PL1 1',
    '0918 PL2 2',
    '0917 PL3 1',
    '0917 PL1 2',
    '0915 PL1 2',
    '0911 PL2 2',
    '0910 PL3 1',
    '0910 PL2 1 E',
    '0909 PL2 1',
    '0909 PL2 2',
    '0909 PL1 1',
    '0908 L02 2',
    '0908 PL1 2',
    '0908 L01 1',
    '0908 PL3 1',
    '0908 PL2 1',
    '0908 L02 1',
    '0908 PL1 1',
    '0820 PL3 1 M',
    '0819 PL2 1',
    '0810 L02 1',
    '0808 L02 1',
    '0808 L01 1',
    '0731 PL1 1',
    '0731 L01 1',
  ];
}

/// Fails every request until a real data source is connected.
class UnavailableAuditDataSource implements AuditDataSource {
  const UnavailableAuditDataSource();

  @override
  Future<List<AuditRecord>> fetchAudits() async =>
      throw const AuditUnavailableException();
}
