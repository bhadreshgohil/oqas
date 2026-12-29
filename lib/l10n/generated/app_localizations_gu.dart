// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get liveSystem => 'લાઇવ સિસ્ટમ';

  @override
  String get loginTagline =>
      'ઔદ્યોગિક કાર્યપ્રવાહ અને સર્વર કાર્યક્ષમતા માટે અદ્યતન સિંક્રનાઇઝેશન.';

  @override
  String get featureRouting => 'સ્માર્ટ કાર્યપ્રવાહ રૂટિંગ';

  @override
  String get featureCycles => 'સ્વચાલિત ઉત્પાદન ચક્ર';

  @override
  String get featureUptime => 'રીઅલ-ટાઇમ અપટાઇમ દેખરેખ';

  @override
  String get featureLatency => 'ઝડપી નોડ પ્રતિસાદ';

  @override
  String get secureLogin => 'સુરક્ષિત લૉગિન';

  @override
  String get username => 'વપરાશકર્તા નામ';

  @override
  String get password => 'પાસવર્ડ';

  @override
  String get showPassword => 'પાસવર્ડ બતાવો';

  @override
  String get hidePassword => 'પાસવર્ડ છુપાવો';

  @override
  String get signIn => 'સાઇન ઇન કરો';

  @override
  String get forgotPassword => 'પાસવર્ડ ભૂલી ગયા';

  @override
  String get usernameRequired => 'તમારું વપરાશકર્તા નામ લખો';

  @override
  String get passwordRequired => 'તમારો પાસવર્ડ લખો';

  @override
  String get forgotPasswordHelp =>
      'પાસવર્ડ રીસેટ કરવા માટે તમારા સિસ્ટમ એડમિનિસ્ટ્રેટરનો સંપર્ક કરો.';

  @override
  String get welcome => 'સ્વાગત છે,';

  @override
  String get navDashboard => 'ડેશબોર્ડ';

  @override
  String get navAuditData => 'ઑડિટ ડેટા';

  @override
  String get comingSoon => 'ટૂંક સમયમાં આવશે';

  @override
  String get accountMenu => 'એકાઉન્ટ મેનૂ';

  @override
  String get useDarkTheme => 'ડાર્ક થીમ';

  @override
  String get useLightTheme => 'લાઇટ થીમ';

  @override
  String get language => 'ભાષા';

  @override
  String get signOut => 'સાઇન આઉટ કરો';

  @override
  String get auditStatus => 'ઑડિટ સ્થિતિ';

  @override
  String get refresh => 'રિફ્રેશ કરો';

  @override
  String get allAudits => 'બધા ઑડિટ';

  @override
  String get filterTitle => 'બહુ-માપદંડ શોધ અને ફિલ્ટર';

  @override
  String get hideFilters => 'ફિલ્ટર છુપાવો';

  @override
  String get showFilters => 'ફિલ્ટર બતાવો';

  @override
  String get clearFilters => 'ફિલ્ટર દૂર કરો';

  @override
  String get searchAuditDate => 'ઑડિટ તારીખ શોધો';

  @override
  String get searchLine => 'લાઇનનું નામ શોધો';

  @override
  String get searchCheckList => 'ચેકલિસ્ટ શોધો';

  @override
  String get searchStatus => 'સ્થિતિ શોધો';

  @override
  String get allStatuses => 'બધી સ્થિતિ';

  @override
  String get dateHint => 'દિવસ-મહિનો-વર્ષ';

  @override
  String get pickDate => 'તારીખ પસંદ કરો';

  @override
  String get clearDate => 'તારીખ દૂર કરો';

  @override
  String get serialNo => 'ક્રમ નં.';

  @override
  String get auditDate => 'ઑડિટ તારીખ';

  @override
  String get proName => 'ઉત્પાદન';

  @override
  String get lineName => 'લાઇન';

  @override
  String get checkListName => 'ચેકલિસ્ટનું નામ';

  @override
  String get shift => 'શિફ્ટ';

  @override
  String get status => 'સ્થિતિ';

  @override
  String get frequency => 'આવૃત્તિ';

  @override
  String get actions => 'ક્રિયા';

  @override
  String get statusPending => 'બાકી';

  @override
  String get statusInProgress => 'પ્રગતિમાં';

  @override
  String get statusCmWaiting => 'CM પ્રતીક્ષા';

  @override
  String get frequencyDay => 'દૈનિક';

  @override
  String get frequencyWeek => 'સાપ્તાહિક';

  @override
  String get frequencyMonth => 'માસિક';

  @override
  String get sortBy => 'ક્રમ';

  @override
  String get openInspection => 'નિરીક્ષણ ખોલો';

  @override
  String recordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count રેકોર્ડ',
    );
    return '$_temp0';
  }

  @override
  String filteredCount(int count, int total) {
    return '$total માંથી $count રેકોર્ડ';
  }

  @override
  String get backToTop => 'ઉપર જાઓ';

  @override
  String get noAudits => 'કોઈ ઑડિટ મળ્યું નથી';

  @override
  String get noItems => 'કોઈ નિરીક્ષણ આઇટમ મળી નથી';

  @override
  String get noMatchesHelp =>
      'આ ફિલ્ટર સાથે કંઈ મેળ ખાતું નથી. વધુ જોવા માટે તેને બદલો અથવા દૂર કરો.';

  @override
  String get nothingYetHelp => 'રેકોર્ડ બનશે ત્યારે અહીં દેખાશે.';

  @override
  String get loadFailed => 'આ યાદી લોડ થઈ શકી નથી';

  @override
  String get lineInspectionDetails => 'લાઇન નિરીક્ષણ વિગતો';

  @override
  String get searchInspItem => 'નિરીક્ષણ આઇટમ શોધો';

  @override
  String get searchSpec => 'સ્પેસિફિકેશન શોધો';

  @override
  String get inspItem => 'નિરીક્ષણ આઇટમ';

  @override
  String get inspMethod => 'નિરીક્ષણ પદ્ધતિ';

  @override
  String get spec => 'સ્પેસિફિકેશન';

  @override
  String get lsl => 'LSL';

  @override
  String get usl => 'USL';

  @override
  String get tgt => 'TGT';

  @override
  String get startInspection => 'નિરીક્ષણ શરૂ કરો';

  @override
  String get invalidCredentials =>
      'વપરાશકર્તા નામ અથવા પાસવર્ડ ખોટો છે. ફરી પ્રયાસ કરો.';

  @override
  String get signInUnavailable => 'સાઇન ઇન હજી સર્વર સાથે જોડાયેલું નથી.';

  @override
  String get dataUnavailable => 'ઑડિટ ડેટા હજી સર્વર સાથે જોડાયેલો નથી.';

  @override
  String get unexpectedError => 'કંઈક ખોટું થયું. ફરી પ્રયાસ કરો.';

  @override
  String get pageNotFound => 'પેજ મળ્યું નથી';

  @override
  String get pageNotFoundHelp => 'તમે ખોલેલું પેજ OQAS માં નથી.';

  @override
  String get goHome => 'હોમ પેજ પર જાઓ';

  @override
  String get goBack => 'પાછા';

  @override
  String get ok => 'બરાબર';

  @override
  String get retry => 'ફરી પ્રયાસ કરો';

  @override
  String get loading => 'લોડ થઈ રહ્યું છે';

  @override
  String get breadcrumbReports => 'રિપોર્ટ';

  @override
  String get breadcrumbActualVsPlan => 'વાસ્તવિક વિ. યોજના જુઓ';

  @override
  String get home => 'હોમ';

  @override
  String get checkpointTitle => 'ઉત્પાદન નિરીક્ષણ | ચેકપોઇન્ટ સ્ક્રીન';

  @override
  String positionOf(int position, int total) {
    return '$total માંથી $position';
  }

  @override
  String get previousCheckpoint => 'પાછલો ચેકપોઇન્ટ';

  @override
  String get nextCheckpoint => 'આગલો ચેકપોઇન્ટ';

  @override
  String get onHold => 'હોલ્ડ પર';

  @override
  String get abort => 'રદ કરો';

  @override
  String get goToHome => 'હોમ પર જાઓ';

  @override
  String get product => 'ઉત્પાદન';

  @override
  String get line => 'લાઇન';

  @override
  String checkpointNumber(int number) {
    return 'ચેકપોઇન્ટ #$number';
  }

  @override
  String get mandatoryStep => 'ફરજિયાત ગુણવત્તા પગલું';

  @override
  String get visualReference => 'દૃશ્ય નિરીક્ષણ સંદર્ભ';

  @override
  String imageOf(int position, int total) {
    return 'ચિત્ર $position / $total';
  }

  @override
  String get previousImage => 'પાછલું ચિત્ર';

  @override
  String get nextImage => 'આગલું ચિત્ર';

  @override
  String get noReferenceImage => 'કોઈ સંદર્ભ ચિત્ર નથી';

  @override
  String get evaluationEntry => 'મૂલ્યાંકન એન્ટ્રી';

  @override
  String get liveEntry => 'લાઇવ એન્ટ્રી';

  @override
  String get specifications => 'સ્પેસિફિકેશન';

  @override
  String get score => 'સ્કોર';

  @override
  String get selectScore => 'સ્કોર પસંદ કરો...';

  @override
  String get scoreRequired => 'સ્કોર પસંદ કરો';

  @override
  String get attachDefectImage => 'ખામીનું ચિત્ર જોડો';

  @override
  String get chooseFile => 'ફાઇલ પસંદ કરો';

  @override
  String get takePhoto => 'ફોટો લો';

  @override
  String get removeImage => 'ચિત્ર દૂર કરો';

  @override
  String get noFileChosen => 'કોઈ ફાઇલ પસંદ કરી નથી';

  @override
  String get imageNotSupported => 'JPG, PNG અથવા WEBP ચિત્ર પસંદ કરો.';

  @override
  String get imageFailed =>
      'ચિત્ર ખોલી શકાયું નહીં. કેમેરા અને ફોટોની પરવાનગી તપાસો.';

  @override
  String get remarks => 'ટિપ્પણી';

  @override
  String get remarksHint => 'સમસ્યા સમજાવો...';

  @override
  String get remarksHelp => 'NG માટે જરૂરી';

  @override
  String get remarksRequired => 'NG પસંદ કરવા માટે સમસ્યા સમજાવો';

  @override
  String get decision => 'નિર્ણય';

  @override
  String get decisionOk => 'OK';

  @override
  String get decisionNg => 'NG';

  @override
  String get decisionNa => 'NA';

  @override
  String get abortTitle => 'આ નિરીક્ષણ રદ કરવું છે?';

  @override
  String get abortHelp =>
      'આ નિરીક્ષણના બધા નોંધાયેલા જવાબો કાઢી નાખવામાં આવશે. આ પાછું લાવી શકાશે નહીં.';

  @override
  String get keepInspecting => 'નિરીક્ષણ ચાલુ રાખો';

  @override
  String get inspectionComplete => 'નિરીક્ષણ પૂર્ણ થયું';

  @override
  String get inspectionCompleteHelp => 'દરેક ચેકપોઇન્ટ પર નિર્ણય નોંધાયેલ છે.';

  @override
  String get reviewAnswers => 'જવાબો જુઓ';

  @override
  String get resumeInspection => 'નિરીક્ષણ ફરી શરૂ કરો';

  @override
  String get viewResults => 'પરિણામો જુઓ';
}
