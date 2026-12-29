// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get liveSystem => 'लाइव सिस्टम';

  @override
  String get loginTagline =>
      'औद्योगिक कार्यप्रवाह और सर्वर दक्षता के लिए उन्नत सिंक्रोनाइज़ेशन।';

  @override
  String get featureRouting => 'स्मार्ट कार्यप्रवाह रूटिंग';

  @override
  String get featureCycles => 'स्वचालित उत्पादन चक्र';

  @override
  String get featureUptime => 'रियल-टाइम अपटाइम निगरानी';

  @override
  String get featureLatency => 'तेज़ नोड प्रतिक्रिया';

  @override
  String get secureLogin => 'सुरक्षित लॉगिन';

  @override
  String get username => 'उपयोगकर्ता नाम';

  @override
  String get password => 'पासवर्ड';

  @override
  String get showPassword => 'पासवर्ड दिखाएँ';

  @override
  String get hidePassword => 'पासवर्ड छिपाएँ';

  @override
  String get signIn => 'साइन इन करें';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए';

  @override
  String get usernameRequired => 'अपना उपयोगकर्ता नाम लिखें';

  @override
  String get passwordRequired => 'अपना पासवर्ड लिखें';

  @override
  String get forgotPasswordHelp =>
      'पासवर्ड रीसेट करने के लिए अपने सिस्टम एडमिनिस्ट्रेटर से संपर्क करें।';

  @override
  String get welcome => 'स्वागत है,';

  @override
  String get navDashboard => 'डैशबोर्ड';

  @override
  String get navAuditData => 'ऑडिट डेटा';

  @override
  String get comingSoon => 'जल्द आ रहा है';

  @override
  String get accountMenu => 'खाता मेनू';

  @override
  String get useDarkTheme => 'डार्क थीम';

  @override
  String get useLightTheme => 'लाइट थीम';

  @override
  String get language => 'भाषा';

  @override
  String get signOut => 'साइन आउट करें';

  @override
  String get auditStatus => 'ऑडिट स्थिति';

  @override
  String get refresh => 'रीफ़्रेश करें';

  @override
  String get allAudits => 'सभी ऑडिट';

  @override
  String get filterTitle => 'बहु-मापदंड खोज और फ़िल्टर';

  @override
  String get hideFilters => 'फ़िल्टर छिपाएँ';

  @override
  String get showFilters => 'फ़िल्टर दिखाएँ';

  @override
  String get clearFilters => 'फ़िल्टर हटाएँ';

  @override
  String get searchAuditDate => 'ऑडिट तिथि खोजें';

  @override
  String get searchLine => 'लाइन का नाम खोजें';

  @override
  String get searchCheckList => 'चेकलिस्ट खोजें';

  @override
  String get searchStatus => 'स्थिति खोजें';

  @override
  String get allStatuses => 'सभी स्थितियाँ';

  @override
  String get dateHint => 'दिन-माह-वर्ष';

  @override
  String get pickDate => 'तिथि चुनें';

  @override
  String get clearDate => 'तिथि हटाएँ';

  @override
  String get serialNo => 'क्र. सं.';

  @override
  String get auditDate => 'ऑडिट तिथि';

  @override
  String get proName => 'उत्पाद';

  @override
  String get lineName => 'लाइन';

  @override
  String get checkListName => 'चेकलिस्ट का नाम';

  @override
  String get shift => 'शिफ़्ट';

  @override
  String get status => 'स्थिति';

  @override
  String get frequency => 'आवृत्ति';

  @override
  String get actions => 'कार्रवाई';

  @override
  String get statusPending => 'लंबित';

  @override
  String get statusInProgress => 'प्रगति पर';

  @override
  String get statusCmWaiting => 'CM प्रतीक्षा';

  @override
  String get frequencyDay => 'दैनिक';

  @override
  String get frequencyWeek => 'साप्ताहिक';

  @override
  String get frequencyMonth => 'मासिक';

  @override
  String get sortBy => 'क्रम';

  @override
  String get openInspection => 'निरीक्षण खोलें';

  @override
  String recordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रिकॉर्ड',
    );
    return '$_temp0';
  }

  @override
  String filteredCount(int count, int total) {
    return '$total में से $count रिकॉर्ड';
  }

  @override
  String get backToTop => 'ऊपर जाएँ';

  @override
  String get noAudits => 'कोई ऑडिट नहीं मिला';

  @override
  String get noItems => 'कोई निरीक्षण आइटम नहीं मिला';

  @override
  String get noMatchesHelp =>
      'इन फ़िल्टर से कुछ मेल नहीं खाता। और देखने के लिए उन्हें बदलें या हटाएँ।';

  @override
  String get nothingYetHelp => 'रिकॉर्ड बनने पर यहाँ दिखाई देंगे।';

  @override
  String get loadFailed => 'यह सूची लोड नहीं हो सकी';

  @override
  String get lineInspectionDetails => 'लाइन निरीक्षण विवरण';

  @override
  String get searchInspItem => 'निरीक्षण आइटम खोजें';

  @override
  String get searchSpec => 'विनिर्देश खोजें';

  @override
  String get inspItem => 'निरीक्षण आइटम';

  @override
  String get inspMethod => 'निरीक्षण विधि';

  @override
  String get spec => 'विनिर्देश';

  @override
  String get lsl => 'LSL';

  @override
  String get usl => 'USL';

  @override
  String get tgt => 'TGT';

  @override
  String get startInspection => 'निरीक्षण शुरू करें';

  @override
  String get invalidCredentials =>
      'उपयोगकर्ता नाम या पासवर्ड गलत है। फिर कोशिश करें।';

  @override
  String get signInUnavailable => 'साइन इन अभी सर्वर से जुड़ा नहीं है।';

  @override
  String get dataUnavailable => 'ऑडिट डेटा अभी सर्वर से जुड़ा नहीं है।';

  @override
  String get unexpectedError => 'कुछ गलत हो गया। फिर कोशिश करें।';

  @override
  String get pageNotFound => 'पेज नहीं मिला';

  @override
  String get pageNotFoundHelp =>
      'आपने जो पेज खोला है वह OQAS में मौजूद नहीं है।';

  @override
  String get goHome => 'होम पेज पर जाएँ';

  @override
  String get goBack => 'वापस';

  @override
  String get ok => 'ठीक है';

  @override
  String get retry => 'फिर कोशिश करें';

  @override
  String get loading => 'लोड हो रहा है';

  @override
  String get breadcrumbReports => 'रिपोर्ट';

  @override
  String get breadcrumbActualVsPlan => 'वास्तविक बनाम योजना देखें';

  @override
  String get home => 'होम';

  @override
  String get checkpointTitle => 'उत्पाद निरीक्षण | चेकपॉइंट स्क्रीन';

  @override
  String positionOf(int position, int total) {
    return '$total में से $position';
  }

  @override
  String get previousCheckpoint => 'पिछला चेकपॉइंट';

  @override
  String get nextCheckpoint => 'अगला चेकपॉइंट';

  @override
  String get onHold => 'होल्ड पर';

  @override
  String get abort => 'रद्द करें';

  @override
  String get goToHome => 'होम पर जाएँ';

  @override
  String get product => 'उत्पाद';

  @override
  String get line => 'लाइन';

  @override
  String checkpointNumber(int number) {
    return 'चेकपॉइंट #$number';
  }

  @override
  String get mandatoryStep => 'अनिवार्य गुणवत्ता चरण';

  @override
  String get visualReference => 'दृश्य निरीक्षण संदर्भ';

  @override
  String imageOf(int position, int total) {
    return 'चित्र $position / $total';
  }

  @override
  String get previousImage => 'पिछला चित्र';

  @override
  String get nextImage => 'अगला चित्र';

  @override
  String get noReferenceImage => 'कोई संदर्भ चित्र नहीं';

  @override
  String get evaluationEntry => 'मूल्यांकन प्रविष्टि';

  @override
  String get liveEntry => 'लाइव प्रविष्टि';

  @override
  String get specifications => 'विनिर्देश';

  @override
  String get score => 'स्कोर';

  @override
  String get selectScore => 'स्कोर चुनें...';

  @override
  String get scoreRequired => 'स्कोर चुनें';

  @override
  String get attachDefectImage => 'दोष का चित्र जोड़ें';

  @override
  String get chooseFile => 'फ़ाइल चुनें';

  @override
  String get takePhoto => 'फ़ोटो लें';

  @override
  String get removeImage => 'चित्र हटाएँ';

  @override
  String get noFileChosen => 'कोई फ़ाइल नहीं चुनी गई';

  @override
  String get imageNotSupported => 'JPG, PNG या WEBP चित्र चुनें।';

  @override
  String get imageFailed =>
      'चित्र नहीं खुल सका। कैमरा और फ़ोटो की अनुमति जाँचें।';

  @override
  String get remarks => 'टिप्पणी';

  @override
  String get remarksHint => 'समस्या बताएँ...';

  @override
  String get remarksHelp => 'NG के लिए आवश्यक';

  @override
  String get remarksRequired => 'NG चुनने के लिए समस्या बताएँ';

  @override
  String get decision => 'निर्णय';

  @override
  String get decisionOk => 'OK';

  @override
  String get decisionNg => 'NG';

  @override
  String get decisionNa => 'NA';

  @override
  String get abortTitle => 'यह निरीक्षण रद्द करें?';

  @override
  String get abortHelp =>
      'इस निरीक्षण के सभी दर्ज उत्तर हटा दिए जाएँगे। इसे वापस नहीं किया जा सकता।';

  @override
  String get keepInspecting => 'निरीक्षण जारी रखें';

  @override
  String get inspectionComplete => 'निरीक्षण पूरा हुआ';

  @override
  String get inspectionCompleteHelp => 'हर चेकपॉइंट पर निर्णय दर्ज है।';

  @override
  String get reviewAnswers => 'उत्तर देखें';

  @override
  String get resumeInspection => 'निरीक्षण फिर शुरू करें';

  @override
  String get viewResults => 'परिणाम देखें';
}
