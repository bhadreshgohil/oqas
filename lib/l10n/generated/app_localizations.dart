import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('gu'),
    Locale('hi'),
  ];

  /// No description provided for @liveSystem.
  ///
  /// In en, this message translates to:
  /// **'LIVE SYSTEM'**
  String get liveSystem;

  /// No description provided for @loginTagline.
  ///
  /// In en, this message translates to:
  /// **'Advanced synchronization for industrial workflows and server efficiency.'**
  String get loginTagline;

  /// No description provided for @featureRouting.
  ///
  /// In en, this message translates to:
  /// **'Intelligent workflow routing'**
  String get featureRouting;

  /// No description provided for @featureCycles.
  ///
  /// In en, this message translates to:
  /// **'Automated production cycles'**
  String get featureCycles;

  /// No description provided for @featureUptime.
  ///
  /// In en, this message translates to:
  /// **'Real-time uptime monitoring'**
  String get featureUptime;

  /// No description provided for @featureLatency.
  ///
  /// In en, this message translates to:
  /// **'Low-latency node response'**
  String get featureLatency;

  /// No description provided for @secureLogin.
  ///
  /// In en, this message translates to:
  /// **'Secure Login'**
  String get secureLogin;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPassword;

  /// No description provided for @usernameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your username'**
  String get usernameRequired;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordRequired;

  /// No description provided for @forgotPasswordHelp.
  ///
  /// In en, this message translates to:
  /// **'Contact your system administrator to reset your password.'**
  String get forgotPasswordHelp;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome,'**
  String get welcome;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'DASHBOARD'**
  String get navDashboard;

  /// No description provided for @navAuditData.
  ///
  /// In en, this message translates to:
  /// **'AUDIT DATA'**
  String get navAuditData;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @accountMenu.
  ///
  /// In en, this message translates to:
  /// **'Account menu'**
  String get accountMenu;

  /// No description provided for @useDarkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark theme'**
  String get useDarkTheme;

  /// No description provided for @useLightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light theme'**
  String get useLightTheme;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @auditStatus.
  ///
  /// In en, this message translates to:
  /// **'Audit Status'**
  String get auditStatus;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @allAudits.
  ///
  /// In en, this message translates to:
  /// **'All Audits'**
  String get allAudits;

  /// No description provided for @filterTitle.
  ///
  /// In en, this message translates to:
  /// **'Multi-Criteria Search & Filter'**
  String get filterTitle;

  /// No description provided for @hideFilters.
  ///
  /// In en, this message translates to:
  /// **'Hide Filters'**
  String get hideFilters;

  /// No description provided for @showFilters.
  ///
  /// In en, this message translates to:
  /// **'Show Filters'**
  String get showFilters;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear Filters'**
  String get clearFilters;

  /// No description provided for @searchAuditDate.
  ///
  /// In en, this message translates to:
  /// **'Search Audit Date'**
  String get searchAuditDate;

  /// No description provided for @searchLine.
  ///
  /// In en, this message translates to:
  /// **'Search Line Name'**
  String get searchLine;

  /// No description provided for @searchCheckList.
  ///
  /// In en, this message translates to:
  /// **'Search Check List'**
  String get searchCheckList;

  /// No description provided for @searchStatus.
  ///
  /// In en, this message translates to:
  /// **'Search Status'**
  String get searchStatus;

  /// No description provided for @allStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get allStatuses;

  /// No description provided for @dateHint.
  ///
  /// In en, this message translates to:
  /// **'dd-mm-yyyy'**
  String get dateHint;

  /// No description provided for @pickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get pickDate;

  /// No description provided for @clearDate.
  ///
  /// In en, this message translates to:
  /// **'Clear date'**
  String get clearDate;

  /// No description provided for @serialNo.
  ///
  /// In en, this message translates to:
  /// **'Sr. No.'**
  String get serialNo;

  /// No description provided for @auditDate.
  ///
  /// In en, this message translates to:
  /// **'Audit Date'**
  String get auditDate;

  /// No description provided for @proName.
  ///
  /// In en, this message translates to:
  /// **'Pro Name'**
  String get proName;

  /// No description provided for @lineName.
  ///
  /// In en, this message translates to:
  /// **'Line Name'**
  String get lineName;

  /// No description provided for @checkListName.
  ///
  /// In en, this message translates to:
  /// **'CheckList Name'**
  String get checkListName;

  /// No description provided for @shift.
  ///
  /// In en, this message translates to:
  /// **'Shift'**
  String get shift;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @frequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequency;

  /// No description provided for @actions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get actions;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @statusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In-Progress'**
  String get statusInProgress;

  /// No description provided for @statusCmWaiting.
  ///
  /// In en, this message translates to:
  /// **'CM Waiting'**
  String get statusCmWaiting;

  /// No description provided for @frequencyDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get frequencyDay;

  /// No description provided for @frequencyWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get frequencyWeek;

  /// No description provided for @frequencyMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get frequencyMonth;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @openInspection.
  ///
  /// In en, this message translates to:
  /// **'Open inspection'**
  String get openInspection;

  /// No description provided for @recordCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 record} other{{count} records}}'**
  String recordCount(int count);

  /// No description provided for @filteredCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} records'**
  String filteredCount(int count, int total);

  /// No description provided for @backToTop.
  ///
  /// In en, this message translates to:
  /// **'Back to top'**
  String get backToTop;

  /// No description provided for @noAudits.
  ///
  /// In en, this message translates to:
  /// **'No audits found'**
  String get noAudits;

  /// No description provided for @noItems.
  ///
  /// In en, this message translates to:
  /// **'No inspection items found'**
  String get noItems;

  /// No description provided for @noMatchesHelp.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches these filters. Change or clear them to see more.'**
  String get noMatchesHelp;

  /// No description provided for @nothingYetHelp.
  ///
  /// In en, this message translates to:
  /// **'Records will appear here once they exist.'**
  String get nothingYetHelp;

  /// No description provided for @loadFailed.
  ///
  /// In en, this message translates to:
  /// **'This list could not be loaded'**
  String get loadFailed;

  /// No description provided for @lineInspectionDetails.
  ///
  /// In en, this message translates to:
  /// **'Line Inspection Details'**
  String get lineInspectionDetails;

  /// No description provided for @searchInspItem.
  ///
  /// In en, this message translates to:
  /// **'Search Insp. Item'**
  String get searchInspItem;

  /// No description provided for @searchSpec.
  ///
  /// In en, this message translates to:
  /// **'Search Spec'**
  String get searchSpec;

  /// No description provided for @inspItem.
  ///
  /// In en, this message translates to:
  /// **'Insp. Item'**
  String get inspItem;

  /// No description provided for @inspMethod.
  ///
  /// In en, this message translates to:
  /// **'Insp. Method'**
  String get inspMethod;

  /// No description provided for @spec.
  ///
  /// In en, this message translates to:
  /// **'Spec'**
  String get spec;

  /// No description provided for @lsl.
  ///
  /// In en, this message translates to:
  /// **'LSL'**
  String get lsl;

  /// No description provided for @usl.
  ///
  /// In en, this message translates to:
  /// **'USL'**
  String get usl;

  /// No description provided for @tgt.
  ///
  /// In en, this message translates to:
  /// **'TGT'**
  String get tgt;

  /// No description provided for @startInspection.
  ///
  /// In en, this message translates to:
  /// **'Start Inspection'**
  String get startInspection;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect username or password. Try again.'**
  String get invalidCredentials;

  /// No description provided for @signInUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sign-in is not connected to a server yet.'**
  String get signInUnavailable;

  /// No description provided for @dataUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Audit data is not connected to a server yet.'**
  String get dataUnavailable;

  /// No description provided for @unexpectedError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get unexpectedError;

  /// No description provided for @pageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get pageNotFound;

  /// No description provided for @pageNotFoundHelp.
  ///
  /// In en, this message translates to:
  /// **'The page you opened does not exist in OQAS.'**
  String get pageNotFoundHelp;

  /// No description provided for @goHome.
  ///
  /// In en, this message translates to:
  /// **'Go to home page'**
  String get goHome;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get goBack;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @breadcrumbReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get breadcrumbReports;

  /// No description provided for @breadcrumbActualVsPlan.
  ///
  /// In en, this message translates to:
  /// **'View Actual vs Plan'**
  String get breadcrumbActualVsPlan;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @checkpointTitle.
  ///
  /// In en, this message translates to:
  /// **'Product Inspection | Checkpoint Screen'**
  String get checkpointTitle;

  /// No description provided for @positionOf.
  ///
  /// In en, this message translates to:
  /// **'{position} of {total}'**
  String positionOf(int position, int total);

  /// No description provided for @previousCheckpoint.
  ///
  /// In en, this message translates to:
  /// **'Previous checkpoint'**
  String get previousCheckpoint;

  /// No description provided for @nextCheckpoint.
  ///
  /// In en, this message translates to:
  /// **'Next checkpoint'**
  String get nextCheckpoint;

  /// No description provided for @onHold.
  ///
  /// In en, this message translates to:
  /// **'On Hold'**
  String get onHold;

  /// No description provided for @abort.
  ///
  /// In en, this message translates to:
  /// **'Abort'**
  String get abort;

  /// No description provided for @goToHome.
  ///
  /// In en, this message translates to:
  /// **'Go To Home'**
  String get goToHome;

  /// No description provided for @product.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get product;

  /// No description provided for @line.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get line;

  /// No description provided for @checkpointNumber.
  ///
  /// In en, this message translates to:
  /// **'CHECKPOINT #{number}'**
  String checkpointNumber(int number);

  /// No description provided for @mandatoryStep.
  ///
  /// In en, this message translates to:
  /// **'Mandatory Quality Step'**
  String get mandatoryStep;

  /// No description provided for @visualReference.
  ///
  /// In en, this message translates to:
  /// **'VISUAL INSPECTION REFERENCE'**
  String get visualReference;

  /// No description provided for @imageOf.
  ///
  /// In en, this message translates to:
  /// **'Image {position} of {total}'**
  String imageOf(int position, int total);

  /// No description provided for @previousImage.
  ///
  /// In en, this message translates to:
  /// **'Previous image'**
  String get previousImage;

  /// No description provided for @nextImage.
  ///
  /// In en, this message translates to:
  /// **'Next image'**
  String get nextImage;

  /// No description provided for @noReferenceImage.
  ///
  /// In en, this message translates to:
  /// **'No reference image'**
  String get noReferenceImage;

  /// No description provided for @evaluationEntry.
  ///
  /// In en, this message translates to:
  /// **'Evaluation Entry'**
  String get evaluationEntry;

  /// No description provided for @liveEntry.
  ///
  /// In en, this message translates to:
  /// **'LIVE ENTRY'**
  String get liveEntry;

  /// No description provided for @specifications.
  ///
  /// In en, this message translates to:
  /// **'Specifications'**
  String get specifications;

  /// No description provided for @score.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get score;

  /// No description provided for @selectScore.
  ///
  /// In en, this message translates to:
  /// **'Select Score...'**
  String get selectScore;

  /// No description provided for @scoreRequired.
  ///
  /// In en, this message translates to:
  /// **'Select a score'**
  String get scoreRequired;

  /// No description provided for @attachDefectImage.
  ///
  /// In en, this message translates to:
  /// **'Attach Defect Image'**
  String get attachDefectImage;

  /// No description provided for @chooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get chooseFile;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get takePhoto;

  /// No description provided for @removeImage.
  ///
  /// In en, this message translates to:
  /// **'Remove image'**
  String get removeImage;

  /// No description provided for @noFileChosen.
  ///
  /// In en, this message translates to:
  /// **'No file chosen'**
  String get noFileChosen;

  /// No description provided for @imageNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Choose a JPG, PNG or WEBP image.'**
  String get imageNotSupported;

  /// No description provided for @imageFailed.
  ///
  /// In en, this message translates to:
  /// **'The image could not be opened. Check the camera and photo permissions.'**
  String get imageFailed;

  /// No description provided for @remarks.
  ///
  /// In en, this message translates to:
  /// **'Remarks'**
  String get remarks;

  /// No description provided for @remarksHint.
  ///
  /// In en, this message translates to:
  /// **'Explain the issue...'**
  String get remarksHint;

  /// No description provided for @remarksHelp.
  ///
  /// In en, this message translates to:
  /// **'Required for NG'**
  String get remarksHelp;

  /// No description provided for @remarksRequired.
  ///
  /// In en, this message translates to:
  /// **'Explain the issue to mark this NG'**
  String get remarksRequired;

  /// No description provided for @decision.
  ///
  /// In en, this message translates to:
  /// **'Decision'**
  String get decision;

  /// No description provided for @decisionOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get decisionOk;

  /// No description provided for @decisionNg.
  ///
  /// In en, this message translates to:
  /// **'NG'**
  String get decisionNg;

  /// No description provided for @decisionNa.
  ///
  /// In en, this message translates to:
  /// **'NA'**
  String get decisionNa;

  /// No description provided for @abortTitle.
  ///
  /// In en, this message translates to:
  /// **'Abort this inspection?'**
  String get abortTitle;

  /// No description provided for @abortHelp.
  ///
  /// In en, this message translates to:
  /// **'All answers recorded for this inspection will be deleted. This cannot be undone.'**
  String get abortHelp;

  /// No description provided for @keepInspecting.
  ///
  /// In en, this message translates to:
  /// **'Keep inspecting'**
  String get keepInspecting;

  /// No description provided for @inspectionComplete.
  ///
  /// In en, this message translates to:
  /// **'Inspection complete'**
  String get inspectionComplete;

  /// No description provided for @inspectionCompleteHelp.
  ///
  /// In en, this message translates to:
  /// **'Every checkpoint has a decision.'**
  String get inspectionCompleteHelp;

  /// No description provided for @reviewAnswers.
  ///
  /// In en, this message translates to:
  /// **'Review answers'**
  String get reviewAnswers;

  /// No description provided for @resumeInspection.
  ///
  /// In en, this message translates to:
  /// **'Resume Inspection'**
  String get resumeInspection;

  /// No description provided for @viewResults.
  ///
  /// In en, this message translates to:
  /// **'View Results'**
  String get viewResults;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'gu', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
