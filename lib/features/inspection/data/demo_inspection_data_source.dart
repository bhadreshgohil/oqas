import '../domain/inspection_item.dart';
import '../domain/inspection_progress.dart';
import 'inspection_data_source.dart';

/// Sample checklist, the same for every audit, so the pages can be tried
/// without a server. Results are kept until the app closes. Never used in release builds; see
/// `inspectionDataSourceProvider`.
class DemoInspectionDataSource implements InspectionDataSource {
  final Map<int, InspectionProgress> _progress = {};

  static const Duration _latency = Duration(milliseconds: 700);
  static const Duration _saveLatency = Duration(milliseconds: 350);

  @override
  Future<List<InspectionItem>> fetchItems(int auditId) async {
    await Future<void>.delayed(_latency);
    return _rows.trim().split('\n').indexed.map(_parse).toList();
  }

  @override
  Future<InspectionProgress> fetchProgress(int auditId) async =>
      _progress[auditId] ?? const InspectionProgress();

  @override
  Future<void> saveResult(int auditId, int itemId, CheckResult result) async {
    await Future<void>.delayed(_saveLatency);
    _progress[auditId] = (await fetchProgress(
      auditId,
    )).withResult(itemId, result);
  }

  @override
  Future<void> hold(int auditId) async {
    await Future<void>.delayed(_saveLatency);
    _progress[auditId] = (await fetchProgress(auditId)).held();
  }

  @override
  Future<void> abort(int auditId) async {
    await Future<void>.delayed(_saveLatency);
    _progress.remove(auditId);
  }

  static InspectionItem _parse((int, String) indexedRow) {
    final (index, row) = indexedRow;
    final cells = row.trim().split('|');
    num? limit(int i) => i < cells.length ? num.tryParse(cells[i]) : null;
    return InspectionItem(
      id: index + 1,
      number: int.parse(cells[0]),
      name: cells[1],
      method: cells[2],
      spec: cells[3],
      lowerLimit: limit(4),
      upperLimit: limit(5),
      target: limit(6),
      referenceImages: const [
        ReferenceImage(label: 'Inspection Sample 1'),
        ReferenceImage(label: 'Inspection Sample 2'),
      ],
    );
  }

  /// number | item | method | spec | LSL | USL | TGT
  static const String _rows = '''
14|Are there any personnel changes?|Line layout|Confirmation of placement of personnel changes (vacation, outing, new entry, etc.)|0|10
3|Are there facilities changes?|Process verification|4M Confirmation of Report and Confirmation of Nonconformity Factor
5|Is there any concern about damages on parts during storage / input / use?|Process verification|There should be no nonconforming elements
6|Confirmation of BOM List and parts comparison when changing model|BOM list-parts, model change check sheet|Check 100% of components
5|Wait for work TAG' Use Compliance(at rest)|Process verification|Use Task Waiting TAG
10|Whether or not there is a work guide, and whether or not the work guide is in agreement with the wo|Process verification|The work instructions should match the actual work contents
8|Insulators, various pads, etc. Are assembled in the correct position under the PCB?|Process verification|The work instructions should match the actual work contents
7|LVDS, Connector Clamped / Locked and Crimped Tape|Hand pull / lift|Parts should be tight / fixed, tape-compressed / wire-free
11|Perform frequent / sequential inspection Fidelity|Process verification|It should be faithfully maintained.
12|Is the torque of the driver measured / managed?|Torque Meter, Work Instructions|Be satisfied with the regulations
12|Antistatic arm (foot) check whether there is daily check (check & execution possibility)|Check sheet, Sheet|Always / Actual Management
13|PCBA packaging suitability (luggage, box, bubble bag, etc.)|ESD Test Meter|Must meet each criterion
15|Daily dummy test and check sheet creation / management|Check the actual run level|Procedure / Method / Decision to be agreed
16|Matching test criteria and equipment setting by destination|National Standard Specification|Must match local standards
17|External input terminal inspection and measuring instrument, jig setting suitable?|Process verification|External terminal test and measuring instrument,Jig Setting condition Appropriate
18|Sampling inspection compliance (HDMI,Component,AV,USB)|* Lot / Number of terminals|Same as Sampling standard
19|Is the illuminance of the W / B adjustment process appropriate?|Illuminometer, work guide|100Lux↓||100
1|Check TV signal and field strength by country|Signal Table by Country|Missing inspection and check field strength, No abnormality
20|Light leakage (black pattern) / leak (green pattern) / Spot inspection is carried out?|Inspection guide, illuminometer|10Lux ↓, 1M distance, level table||10
21|Is there a shock test?|Sponge hammer (soft material)|10kg / Cm, 30cm distance, 3 times ↑
22|What is the concern about Missing Instop / Missing Time?|Time8 seconds (between Instop and Plug Off|Secondary device (FCR installation) Appropriateness
23|Is the illumination required for inspection secured?|Light meter (based on Pallet)|600 Lux ↑||600
24|Are there any missing scans and missing records for defective products?|Data or System Check|There is no missing record of bad history
24|Compliance with ESD & EOS measures in the repair process|Process verification|No abnormality
25|Is the process of waiting / finished product classification and re-input process appropriate?|Whether to use segment, TAG,|No distinction and no abnormality
26|Are there any concerns about S / C, Damage to the product?|Conveyor transfer connection|Damage No worries
27|Is there a direct printing error or a problem?|Process verification|No abnormality
28|Is equipment in good condition?|Check the Management Sheet|No abnormality
29|Standard Label, Standard board operation and Accessory Scan operation|Possibility of reference during inspection, Scan System|Check whether standard board operation and accessory scan
30|Box misalignment, Tapping No defect|Work instructions|No abnormality
31|BANDING / LAPPING EQUIPMENT SETTING MANAGEMENT|check sheet|Periodic management: 1 time / 1 day, Adhesion strength
32|Is there any box damage after banding / lapping?|Visual confirmation|No damage to the box
33|Do you conduct a key inspection of major quality issues?|Quality Issue, Data|History Retention / Referencing
''';
}

/// Fails every request until a real data source is connected.
class UnavailableInspectionDataSource implements InspectionDataSource {
  const UnavailableInspectionDataSource();

  @override
  Future<List<InspectionItem>> fetchItems(int auditId) => _fail();

  @override
  Future<InspectionProgress> fetchProgress(int auditId) => _fail();

  @override
  Future<void> saveResult(int auditId, int itemId, CheckResult result) =>
      _fail();

  @override
  Future<void> hold(int auditId) => _fail();

  @override
  Future<void> abort(int auditId) => _fail();

  Future<Never> _fail() async => throw const InspectionUnavailableException();
}
