// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get liveSystem => 'LIVE SYSTEM';

  @override
  String get loginTagline =>
      'Advanced synchronization for industrial workflows and server efficiency.';

  @override
  String get featureRouting => 'Intelligent workflow routing';

  @override
  String get featureCycles => 'Automated production cycles';

  @override
  String get featureUptime => 'Real-time uptime monitoring';

  @override
  String get featureLatency => 'Low-latency node response';

  @override
  String get secureLogin => 'Secure Login';

  @override
  String get username => 'Username';

  @override
  String get password => 'Password';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get signIn => 'Sign in';

  @override
  String get forgotPassword => 'Forgot Password';

  @override
  String get usernameRequired => 'Enter your username';

  @override
  String get passwordRequired => 'Enter your password';

  @override
  String get forgotPasswordHelp =>
      'Contact your system administrator to reset your password.';

  @override
  String get welcome => 'Welcome,';

  @override
  String get navDashboard => 'DASHBOARD';

  @override
  String get navAuditData => 'AUDIT DATA';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get accountMenu => 'Account menu';

  @override
  String get useDarkTheme => 'Dark theme';

  @override
  String get useLightTheme => 'Light theme';

  @override
  String get language => 'Language';

  @override
  String get signOut => 'Sign out';

  @override
  String get auditStatus => 'Audit Status';

  @override
  String get refresh => 'Refresh';

  @override
  String get allAudits => 'All Audits';

  @override
  String get filterTitle => 'Multi-Criteria Search & Filter';

  @override
  String get hideFilters => 'Hide Filters';

  @override
  String get showFilters => 'Show Filters';

  @override
  String get clearFilters => 'Clear Filters';

  @override
  String get searchAuditDate => 'Search Audit Date';

  @override
  String get searchLine => 'Search Line Name';

  @override
  String get searchCheckList => 'Search Check List';

  @override
  String get searchStatus => 'Search Status';

  @override
  String get allStatuses => 'All statuses';

  @override
  String get dateHint => 'dd-mm-yyyy';

  @override
  String get pickDate => 'Pick a date';

  @override
  String get clearDate => 'Clear date';

  @override
  String get serialNo => 'Sr. No.';

  @override
  String get auditDate => 'Audit Date';

  @override
  String get proName => 'Pro Name';

  @override
  String get lineName => 'Line Name';

  @override
  String get checkListName => 'CheckList Name';

  @override
  String get shift => 'Shift';

  @override
  String get status => 'Status';

  @override
  String get frequency => 'Frequency';

  @override
  String get actions => 'Actions';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusInProgress => 'In-Progress';

  @override
  String get statusCmWaiting => 'CM Waiting';

  @override
  String get frequencyDay => 'Day';

  @override
  String get frequencyWeek => 'Week';

  @override
  String get frequencyMonth => 'Month';

  @override
  String get sortBy => 'Sort by';

  @override
  String get openInspection => 'Open inspection';

  @override
  String recordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count records',
      one: '1 record',
    );
    return '$_temp0';
  }

  @override
  String filteredCount(int count, int total) {
    return '$count of $total records';
  }

  @override
  String get backToTop => 'Back to top';

  @override
  String get noAudits => 'No audits found';

  @override
  String get noItems => 'No inspection items found';

  @override
  String get noMatchesHelp =>
      'Nothing matches these filters. Change or clear them to see more.';

  @override
  String get nothingYetHelp => 'Records will appear here once they exist.';

  @override
  String get loadFailed => 'This list could not be loaded';

  @override
  String get lineInspectionDetails => 'Line Inspection Details';

  @override
  String get searchInspItem => 'Search Insp. Item';

  @override
  String get searchSpec => 'Search Spec';

  @override
  String get inspItem => 'Insp. Item';

  @override
  String get inspMethod => 'Insp. Method';

  @override
  String get spec => 'Spec';

  @override
  String get lsl => 'LSL';

  @override
  String get usl => 'USL';

  @override
  String get tgt => 'TGT';

  @override
  String get startInspection => 'Start Inspection';

  @override
  String get invalidCredentials => 'Incorrect username or password. Try again.';

  @override
  String get signInUnavailable => 'Sign-in is not connected to a server yet.';

  @override
  String get dataUnavailable => 'Audit data is not connected to a server yet.';

  @override
  String get unexpectedError => 'Something went wrong. Try again.';

  @override
  String get pageNotFound => 'Page not found';

  @override
  String get pageNotFoundHelp => 'The page you opened does not exist in OQAS.';

  @override
  String get goHome => 'Go to home page';

  @override
  String get goBack => 'Back';

  @override
  String get ok => 'OK';

  @override
  String get retry => 'Try again';

  @override
  String get loading => 'Loading';

  @override
  String get breadcrumbReports => 'Reports';

  @override
  String get breadcrumbActualVsPlan => 'View Actual vs Plan';

  @override
  String get home => 'Home';

  @override
  String get checkpointTitle => 'Product Inspection | Checkpoint Screen';

  @override
  String positionOf(int position, int total) {
    return '$position of $total';
  }

  @override
  String get previousCheckpoint => 'Previous checkpoint';

  @override
  String get nextCheckpoint => 'Next checkpoint';

  @override
  String get onHold => 'On Hold';

  @override
  String get abort => 'Abort';

  @override
  String get goToHome => 'Go To Home';

  @override
  String get product => 'Product';

  @override
  String get line => 'Line';

  @override
  String checkpointNumber(int number) {
    return 'CHECKPOINT #$number';
  }

  @override
  String get mandatoryStep => 'Mandatory Quality Step';

  @override
  String get visualReference => 'VISUAL INSPECTION REFERENCE';

  @override
  String imageOf(int position, int total) {
    return 'Image $position of $total';
  }

  @override
  String get previousImage => 'Previous image';

  @override
  String get nextImage => 'Next image';

  @override
  String get noReferenceImage => 'No reference image';

  @override
  String get evaluationEntry => 'Evaluation Entry';

  @override
  String get liveEntry => 'LIVE ENTRY';

  @override
  String get specifications => 'Specifications';

  @override
  String get score => 'Score';

  @override
  String get selectScore => 'Select Score...';

  @override
  String get scoreRequired => 'Select a score';

  @override
  String get attachDefectImage => 'Attach Defect Image';

  @override
  String get chooseFile => 'Choose file';

  @override
  String get takePhoto => 'Take a photo';

  @override
  String get removeImage => 'Remove image';

  @override
  String get noFileChosen => 'No file chosen';

  @override
  String get imageNotSupported => 'Choose a JPG, PNG or WEBP image.';

  @override
  String get imageFailed =>
      'The image could not be opened. Check the camera and photo permissions.';

  @override
  String get remarks => 'Remarks';

  @override
  String get remarksHint => 'Explain the issue...';

  @override
  String get remarksHelp => 'Required for NG';

  @override
  String get remarksRequired => 'Explain the issue to mark this NG';

  @override
  String get decision => 'Decision';

  @override
  String get decisionOk => 'OK';

  @override
  String get decisionNg => 'NG';

  @override
  String get decisionNa => 'NA';

  @override
  String get abortTitle => 'Abort this inspection?';

  @override
  String get abortHelp =>
      'All answers recorded for this inspection will be deleted. This cannot be undone.';

  @override
  String get keepInspecting => 'Keep inspecting';

  @override
  String get inspectionComplete => 'Inspection complete';

  @override
  String get inspectionCompleteHelp => 'Every checkpoint has a decision.';

  @override
  String get reviewAnswers => 'Review answers';

  @override
  String get resumeInspection => 'Resume Inspection';

  @override
  String get viewResults => 'View Results';
}
