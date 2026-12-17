import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bg.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_no.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sv.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('bg'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('et'),
    Locale('fi'),
    Locale('fr'),
    Locale('hr'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('nl'),
    Locale('no'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sl'),
    Locale('sv'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'BirdNET-Pi'**
  String get appTitle;

  /// No description provided for @birdMonitoring.
  ///
  /// In en, this message translates to:
  /// **'Bird Monitoring'**
  String get birdMonitoring;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @recordings.
  ///
  /// In en, this message translates to:
  /// **'Recordings'**
  String get recordings;

  /// No description provided for @liveStream.
  ///
  /// In en, this message translates to:
  /// **'Live Stream'**
  String get liveStream;

  /// No description provided for @liveSpectrogram.
  ///
  /// In en, this message translates to:
  /// **'Live Spectrogram'**
  String get liveSpectrogram;

  /// No description provided for @speciesManagement.
  ///
  /// In en, this message translates to:
  /// **'SPECIES MANAGEMENT'**
  String get speciesManagement;

  /// No description provided for @inclusionList.
  ///
  /// In en, this message translates to:
  /// **'Inclusion List'**
  String get inclusionList;

  /// No description provided for @exclusionList.
  ///
  /// In en, this message translates to:
  /// **'Exclusion List'**
  String get exclusionList;

  /// No description provided for @analysisLog.
  ///
  /// In en, this message translates to:
  /// **'Analysis Log'**
  String get analysisLog;

  /// No description provided for @openWebInterface.
  ///
  /// In en, this message translates to:
  /// **'Open Web Interface'**
  String get openWebInterface;

  /// No description provided for @loadingLiveSpectrogram.
  ///
  /// In en, this message translates to:
  /// **'Loading Live Spectrogram...'**
  String get loadingLiveSpectrogram;

  /// No description provided for @spectrogramInstruction.
  ///
  /// In en, this message translates to:
  /// **'If audio does not start automatically, please interact with the page or check your browser permissions.'**
  String get spectrogramInstruction;

  /// No description provided for @configureServerFirst.
  ///
  /// In en, this message translates to:
  /// **'Configure the server address in Settings first'**
  String get configureServerFirst;

  /// No description provided for @recentDetections.
  ///
  /// In en, this message translates to:
  /// **'Recent Detections'**
  String get recentDetections;

  /// No description provided for @latestDetection.
  ///
  /// In en, this message translates to:
  /// **'Latest Detection'**
  String get latestDetection;

  /// No description provided for @audioFile.
  ///
  /// In en, this message translates to:
  /// **'Audio File'**
  String get audioFile;

  /// No description provided for @playing.
  ///
  /// In en, this message translates to:
  /// **'Playing'**
  String get playing;

  /// No description provided for @noDetectionsToday.
  ///
  /// In en, this message translates to:
  /// **'No detections today'**
  String get noDetectionsToday;

  /// No description provided for @systemListening.
  ///
  /// In en, this message translates to:
  /// **'The system is listening...'**
  String get systemListening;

  /// No description provided for @errorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorOccurred;

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @detectionsAllTime.
  ///
  /// In en, this message translates to:
  /// **'Detections\nall time'**
  String get detectionsAllTime;

  /// No description provided for @detectionsToday.
  ///
  /// In en, this message translates to:
  /// **'Detections\ntoday'**
  String get detectionsToday;

  /// No description provided for @detectionsLastHour.
  ///
  /// In en, this message translates to:
  /// **'Detections\nlast hour'**
  String get detectionsLastHour;

  /// No description provided for @speciesToday.
  ///
  /// In en, this message translates to:
  /// **'Species\ntoday'**
  String get speciesToday;

  /// No description provided for @speciesAllTime.
  ///
  /// In en, this message translates to:
  /// **'Species\nall time'**
  String get speciesAllTime;

  /// No description provided for @statsLoadingError.
  ///
  /// In en, this message translates to:
  /// **'Error loading statistics'**
  String get statsLoadingError;

  /// No description provided for @todaysDetections.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Detections'**
  String get todaysDetections;

  /// No description provided for @noDetectionsForSpecies.
  ///
  /// In en, this message translates to:
  /// **'No detections for this species'**
  String get noDetectionsForSpecies;

  /// No description provided for @removeFilter.
  ///
  /// In en, this message translates to:
  /// **'Remove filter'**
  String get removeFilter;

  /// No description provided for @detectionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} detections'**
  String detectionsCount(int count);

  /// No description provided for @filterDetections.
  ///
  /// In en, this message translates to:
  /// **'Filter Detections'**
  String get filterDetections;

  /// No description provided for @minimumConfidenceThreshold.
  ///
  /// In en, this message translates to:
  /// **'Minimum Confidence Threshold'**
  String get minimumConfidenceThreshold;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @charts.
  ///
  /// In en, this message translates to:
  /// **'Charts'**
  String get charts;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily;

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @detectionsBySpecies.
  ///
  /// In en, this message translates to:
  /// **'Detections by Species'**
  String get detectionsBySpecies;

  /// No description provided for @hourlyDistribution.
  ///
  /// In en, this message translates to:
  /// **'Hourly Distribution'**
  String get hourlyDistribution;

  /// No description provided for @noChartAvailable.
  ///
  /// In en, this message translates to:
  /// **'No chart available'**
  String get noChartAvailable;

  /// No description provided for @weeklyReport.
  ///
  /// In en, this message translates to:
  /// **'Weekly Report'**
  String get weeklyReport;

  /// No description provided for @monthlyReport.
  ///
  /// In en, this message translates to:
  /// **'Monthly Report'**
  String get monthlyReport;

  /// No description provided for @newSpecies.
  ///
  /// In en, this message translates to:
  /// **'New Species'**
  String get newSpecies;

  /// No description provided for @newFemale.
  ///
  /// In en, this message translates to:
  /// **'New!'**
  String get newFemale;

  /// No description provided for @identifiedSpecies.
  ///
  /// In en, this message translates to:
  /// **'Identified Species'**
  String get identifiedSpecies;

  /// No description provided for @byDate.
  ///
  /// In en, this message translates to:
  /// **'By Date'**
  String get byDate;

  /// No description provided for @bySpecies.
  ///
  /// In en, this message translates to:
  /// **'By Species'**
  String get bySpecies;

  /// No description provided for @exportToEbird.
  ///
  /// In en, this message translates to:
  /// **'Export to eBird ({date})'**
  String exportToEbird(String date);

  /// No description provided for @noRecordings.
  ///
  /// In en, this message translates to:
  /// **'No recordings'**
  String get noRecordings;

  /// No description provided for @deleteRecording.
  ///
  /// In en, this message translates to:
  /// **'Delete Recording'**
  String get deleteRecording;

  /// No description provided for @deleteRecordingConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete \"{name}\" from {date} {time}?'**
  String deleteRecordingConfirmation(String name, String date, String time);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @noSpeciesFound.
  ///
  /// In en, this message translates to:
  /// **'No species found.'**
  String get noSpeciesFound;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @noRecordingsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No recordings available.'**
  String get noRecordingsAvailable;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @changeId.
  ///
  /// In en, this message translates to:
  /// **'Change ID'**
  String get changeId;

  /// No description provided for @protect.
  ///
  /// In en, this message translates to:
  /// **'Protect'**
  String get protect;

  /// No description provided for @unprotect.
  ///
  /// In en, this message translates to:
  /// **'Unprotect'**
  String get unprotect;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @cannotDownloadFile.
  ///
  /// In en, this message translates to:
  /// **'Cannot download file'**
  String get cannotDownloadFile;

  /// No description provided for @errorLoading.
  ///
  /// In en, this message translates to:
  /// **'Error loading'**
  String get errorLoading;

  /// No description provided for @autoDetectionsViaBirdNet.
  ///
  /// In en, this message translates to:
  /// **'Automatic detections via BirdNET-Pi...'**
  String get autoDetectionsViaBirdNet;

  /// No description provided for @downloadStartedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Download started successfully!'**
  String get downloadStartedSuccessfully;

  /// No description provided for @cannotDownloadCsv.
  ///
  /// In en, this message translates to:
  /// **'Cannot download CSV.'**
  String get cannotDownloadCsv;

  /// No description provided for @zipDownloadInProgress.
  ///
  /// In en, this message translates to:
  /// **'ZIP download in progress...'**
  String get zipDownloadInProgress;

  /// No description provided for @cannotOpenZipUrl.
  ///
  /// In en, this message translates to:
  /// **'Cannot open URL for ZIP download'**
  String get cannotOpenZipUrl;

  /// No description provided for @serverDidNotReturnDownloadUrl.
  ///
  /// In en, this message translates to:
  /// **'The server did not return the download URL.'**
  String get serverDidNotReturnDownloadUrl;

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get unknownError;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'Server Error'**
  String get serverError;

  /// No description provided for @ebirdExport.
  ///
  /// In en, this message translates to:
  /// **'eBird Export'**
  String get ebirdExport;

  /// No description provided for @generateCsvForEbird.
  ///
  /// In en, this message translates to:
  /// **'Generate CSV for eBird'**
  String get generateCsvForEbird;

  /// No description provided for @downloadAudioZip.
  ///
  /// In en, this message translates to:
  /// **'Generate audio ZIP files for eBird'**
  String get downloadAudioZip;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @continueStep.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueStep;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// No description provided for @configuration.
  ///
  /// In en, this message translates to:
  /// **'Configuration'**
  String get configuration;

  /// No description provided for @summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summary;

  /// No description provided for @autoRemoveLessThan80.
  ///
  /// In en, this message translates to:
  /// **'Automatically remove < 80%'**
  String get autoRemoveLessThan80;

  /// No description provided for @speciesRead.
  ///
  /// In en, this message translates to:
  /// **'Species read: {totalSpecies} | Occurrences: {totalDetects}'**
  String speciesRead(int totalSpecies, int totalDetects);

  /// No description provided for @detectionsCountStr.
  ///
  /// In en, this message translates to:
  /// **'{count} detections'**
  String detectionsCountStr(int count);

  /// No description provided for @protocol.
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get protocol;

  /// No description provided for @stationaryPoint.
  ///
  /// In en, this message translates to:
  /// **'Stationary - Fixed point'**
  String get stationaryPoint;

  /// No description provided for @nocturnalFlightCall.
  ///
  /// In en, this message translates to:
  /// **'Nocturnal Flight Call (NFC)'**
  String get nocturnalFlightCall;

  /// No description provided for @incidental.
  ///
  /// In en, this message translates to:
  /// **'Incidental'**
  String get incidental;

  /// No description provided for @localityName.
  ///
  /// In en, this message translates to:
  /// **'Locality Name *'**
  String get localityName;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Required field'**
  String get requiredField;

  /// No description provided for @numberOfObservers.
  ///
  /// In en, this message translates to:
  /// **'Number of Observers'**
  String get numberOfObservers;

  /// No description provided for @additionalComments.
  ///
  /// In en, this message translates to:
  /// **'Additional Comments'**
  String get additionalComments;

  /// No description provided for @includeAudioFileNamesInComments.
  ///
  /// In en, this message translates to:
  /// **'Include audio file names in comments'**
  String get includeAudioFileNamesInComments;

  /// No description provided for @readyForExport.
  ///
  /// In en, this message translates to:
  /// **'Ready for export'**
  String get readyForExport;

  /// No description provided for @totalUniqueSpecies.
  ///
  /// In en, this message translates to:
  /// **'Total Species (Unique)'**
  String get totalUniqueSpecies;

  /// No description provided for @hourlyModeledChecklists.
  ///
  /// In en, this message translates to:
  /// **'Hourly modeled checklists'**
  String get hourlyModeledChecklists;

  /// No description provided for @averageConfidence.
  ///
  /// In en, this message translates to:
  /// **'Average Confidence'**
  String get averageConfidence;

  /// No description provided for @wizardInfoText.
  ///
  /// In en, this message translates to:
  /// **'By pressing \"Generate CSV\", the file will be compiled dividing the stations by hour, ready to be uploaded to eBird.'**
  String get wizardInfoText;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @systemLogs.
  ///
  /// In en, this message translates to:
  /// **'System Logs'**
  String get systemLogs;

  /// No description provided for @systemTools.
  ///
  /// In en, this message translates to:
  /// **'System Tools'**
  String get systemTools;

  /// No description provided for @systemControls.
  ///
  /// In en, this message translates to:
  /// **'System Controls'**
  String get systemControls;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restart;

  /// No description provided for @restartRaspberryPi.
  ///
  /// In en, this message translates to:
  /// **'Restart the Raspberry Pi'**
  String get restartRaspberryPi;

  /// No description provided for @areYouSureYouWantToRestart.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to restart the system?'**
  String get areYouSureYouWantToRestart;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @updateBirdNetPi.
  ///
  /// In en, this message translates to:
  /// **'Update BirdNET-Pi to the latest version'**
  String get updateBirdNetPi;

  /// No description provided for @doYouWantToUpdateBirdNet.
  ///
  /// In en, this message translates to:
  /// **'Do you want to update BirdNET-Pi?'**
  String get doYouWantToUpdateBirdNet;

  /// No description provided for @shutdown.
  ///
  /// In en, this message translates to:
  /// **'Shutdown'**
  String get shutdown;

  /// No description provided for @shutdownRaspberryPi.
  ///
  /// In en, this message translates to:
  /// **'Shutdown the Raspberry Pi'**
  String get shutdownRaspberryPi;

  /// No description provided for @areYouSureYouWantToShutdown.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to shutdown the system?'**
  String get areYouSureYouWantToShutdown;

  /// No description provided for @clearAllData.
  ///
  /// In en, this message translates to:
  /// **'Clear All Data'**
  String get clearAllData;

  /// No description provided for @removeAllRecordingsAndDetections.
  ///
  /// In en, this message translates to:
  /// **'Remove all recordings and detections'**
  String get removeAllRecordingsAndDetections;

  /// No description provided for @warningAllDataWillBeDeleted.
  ///
  /// In en, this message translates to:
  /// **'WARNING: All data will be permanently deleted. Continue?'**
  String get warningAllDataWillBeDeleted;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @liveAudioStream.
  ///
  /// In en, this message translates to:
  /// **'Live Audio Stream'**
  String get liveAudioStream;

  /// No description provided for @birdNetAnalysis.
  ///
  /// In en, this message translates to:
  /// **'BirdNET Analysis'**
  String get birdNetAnalysis;

  /// No description provided for @birdNetRecording.
  ///
  /// In en, this message translates to:
  /// **'BirdNET Recording'**
  String get birdNetRecording;

  /// No description provided for @birdNetLog.
  ///
  /// In en, this message translates to:
  /// **'BirdNET Log'**
  String get birdNetLog;

  /// No description provided for @chartViewer.
  ///
  /// In en, this message translates to:
  /// **'Chart Viewer'**
  String get chartViewer;

  /// No description provided for @spectrogram.
  ///
  /// In en, this message translates to:
  /// **'Spectrogram'**
  String get spectrogram;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @stopServices.
  ///
  /// In en, this message translates to:
  /// **'Stop Services'**
  String get stopServices;

  /// No description provided for @restartServices.
  ///
  /// In en, this message translates to:
  /// **'Restart Services'**
  String get restartServices;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @execution.
  ///
  /// In en, this message translates to:
  /// **'Execution:'**
  String get execution;

  /// No description provided for @commandExecuted.
  ///
  /// In en, this message translates to:
  /// **'✅ Command executed'**
  String get commandExecuted;

  /// No description provided for @errorMsg.
  ///
  /// In en, this message translates to:
  /// **'❌ Error: {error}'**
  String errorMsg(String error);

  /// No description provided for @errorMsgSimple.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorMsgSimple(String error);

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @basicSettings.
  ///
  /// In en, this message translates to:
  /// **'Basic Settings'**
  String get basicSettings;

  /// No description provided for @basicSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure time, location, language, and notifications.'**
  String get basicSettingsSubtitle;

  /// No description provided for @advancedSettings.
  ///
  /// In en, this message translates to:
  /// **'Advanced Settings'**
  String get advancedSettings;

  /// No description provided for @advancedSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure audio, privacy, disk management, and more.'**
  String get advancedSettingsSubtitle;

  /// No description provided for @connection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get connection;

  /// No description provided for @birdNetPiServerAddress.
  ///
  /// In en, this message translates to:
  /// **'BirdNET-Pi Server Address'**
  String get birdNetPiServerAddress;

  /// No description provided for @enterIpOrHostname.
  ///
  /// In en, this message translates to:
  /// **'Enter the IP address or hostname of your Raspberry Pi'**
  String get enterIpOrHostname;

  /// No description provided for @testInProgress.
  ///
  /// In en, this message translates to:
  /// **'Test in progress...'**
  String get testInProgress;

  /// No description provided for @saveAndTestConnection.
  ///
  /// In en, this message translates to:
  /// **'Save and Test Connection'**
  String get saveAndTestConnection;

  /// No description provided for @deviceInformation.
  ///
  /// In en, this message translates to:
  /// **'Device Information'**
  String get deviceInformation;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @notConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get notConnected;

  /// No description provided for @configureServerAddress.
  ///
  /// In en, this message translates to:
  /// **'Configure the server address'**
  String get configureServerAddress;

  /// No description provided for @latitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get latitude;

  /// No description provided for @longitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get longitude;

  /// No description provided for @locality.
  ///
  /// In en, this message translates to:
  /// **'Locality'**
  String get locality;

  /// No description provided for @stateProvince.
  ///
  /// In en, this message translates to:
  /// **'State/Province'**
  String get stateProvince;

  /// No description provided for @countryCode.
  ///
  /// In en, this message translates to:
  /// **'Country Code'**
  String get countryCode;

  /// No description provided for @information.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get information;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0'**
  String get appVersion;

  /// No description provided for @appDescription.
  ///
  /// In en, this message translates to:
  /// **'Companion app for BirdNET-Pi. Monitor bird detections from your Raspberry Pi.'**
  String get appDescription;

  /// No description provided for @connectedTo.
  ///
  /// In en, this message translates to:
  /// **'✅ Connected to {url}'**
  String connectedTo(String url);

  /// No description provided for @cannotConnectTo.
  ///
  /// In en, this message translates to:
  /// **'❌ Cannot connect to {url}'**
  String cannotConnectTo(String url);

  /// No description provided for @errorLoadingSettings.
  ///
  /// In en, this message translates to:
  /// **'Error loading settings: {error}'**
  String errorLoadingSettings(String error);

  /// No description provided for @basicSettingsSavedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Basic settings saved successfully'**
  String get basicSettingsSavedSuccessfully;

  /// No description provided for @errorWhileSaving.
  ///
  /// In en, this message translates to:
  /// **'Error while saving'**
  String get errorWhileSaving;

  /// No description provided for @exceptionDuringSave.
  ///
  /// In en, this message translates to:
  /// **'Exception during save: {error}'**
  String exceptionDuringSave(String error);

  /// No description provided for @model.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get model;

  /// No description provided for @selectAModel.
  ///
  /// In en, this message translates to:
  /// **'Select a Model:'**
  String get selectAModel;

  /// No description provided for @speciesRangeModel.
  ///
  /// In en, this message translates to:
  /// **'Species range model V2.4 - V2'**
  String get speciesRangeModel;

  /// No description provided for @speciesOccurrenceFrequencyThreshold.
  ///
  /// In en, this message translates to:
  /// **'Species Occurrence Frequency Threshold [0.0005, 0.99]:'**
  String get speciesOccurrenceFrequencyThreshold;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @siteName.
  ///
  /// In en, this message translates to:
  /// **'Site Name:'**
  String get siteName;

  /// No description provided for @latitudeInput.
  ///
  /// In en, this message translates to:
  /// **'Latitude:'**
  String get latitudeInput;

  /// No description provided for @longitudeInput.
  ///
  /// In en, this message translates to:
  /// **'Longitude:'**
  String get longitudeInput;

  /// No description provided for @birdWeatherToken.
  ///
  /// In en, this message translates to:
  /// **'BirdWeather Token:'**
  String get birdWeatherToken;

  /// No description provided for @notificationsApprise.
  ///
  /// In en, this message translates to:
  /// **'Notifications (Apprise)'**
  String get notificationsApprise;

  /// No description provided for @appriseConfig.
  ///
  /// In en, this message translates to:
  /// **'Apprise Notifications Configuration:'**
  String get appriseConfig;

  /// No description provided for @notificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification Title:'**
  String get notificationTitle;

  /// No description provided for @notificationBody.
  ///
  /// In en, this message translates to:
  /// **'Notification Body:'**
  String get notificationBody;

  /// No description provided for @notifyNewInfrequent.
  ///
  /// In en, this message translates to:
  /// **'Notify each new infrequent species detection'**
  String get notifyNewInfrequent;

  /// No description provided for @notifyFirstDetectionOfDay.
  ///
  /// In en, this message translates to:
  /// **'Notify each species first detection of the day'**
  String get notifyFirstDetectionOfDay;

  /// No description provided for @notifyEachNewDetection.
  ///
  /// In en, this message translates to:
  /// **'Notify each new detection'**
  String get notifyEachNewDetection;

  /// No description provided for @sendWeeklyReport.
  ///
  /// In en, this message translates to:
  /// **'Send weekly report'**
  String get sendWeeklyReport;

  /// No description provided for @minTimeBetweenNotifications.
  ///
  /// In en, this message translates to:
  /// **'Minimum time between notifications of the same species (sec):'**
  String get minTimeBetweenNotifications;

  /// No description provided for @excludeTheseSpecies.
  ///
  /// In en, this message translates to:
  /// **'Exclude these species (comma separated):'**
  String get excludeTheseSpecies;

  /// No description provided for @onlyNotifyForTheseSpecies.
  ///
  /// In en, this message translates to:
  /// **'ONLY notify for these species (comma separated):'**
  String get onlyNotifyForTheseSpecies;

  /// No description provided for @imageSource.
  ///
  /// In en, this message translates to:
  /// **'Image Source'**
  String get imageSource;

  /// No description provided for @imageProvider.
  ///
  /// In en, this message translates to:
  /// **'Image Provider:'**
  String get imageProvider;

  /// No description provided for @flickrApiKey.
  ///
  /// In en, this message translates to:
  /// **'Flickr API Key:'**
  String get flickrApiKey;

  /// No description provided for @flickrFilterEmail.
  ///
  /// In en, this message translates to:
  /// **'Only search photos from this Flickr user:'**
  String get flickrFilterEmail;

  /// No description provided for @localization.
  ///
  /// In en, this message translates to:
  /// **'Localization'**
  String get localization;

  /// No description provided for @databaseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Database Language:'**
  String get databaseLanguage;

  /// No description provided for @otherInfo.
  ///
  /// In en, this message translates to:
  /// **'Other Info'**
  String get otherInfo;

  /// No description provided for @infoSite.
  ///
  /// In en, this message translates to:
  /// **'Info Site:'**
  String get infoSite;

  /// No description provided for @themeWeb.
  ///
  /// In en, this message translates to:
  /// **'Graphic Theme (Web)'**
  String get themeWeb;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @colorScheme.
  ///
  /// In en, this message translates to:
  /// **'Color Scheme:'**
  String get colorScheme;

  /// No description provided for @sfThreshHelp.
  ///
  /// In en, this message translates to:
  /// **'This value is used by the model to constrain the list of possible species that it will try to detect, given the minimum occurrence frequency. A 0.03 threshold means that for a species to be included in this list, it needs to, on average, be seen on at least 3% of historically submitted eBird checklists for your given lat/lon/current week of year. So, the lower the threshold, the rarer the species it will include.'**
  String get sfThreshHelp;

  /// No description provided for @birdWeatherHelp.
  ///
  /// In en, this message translates to:
  /// **'BirdWeather is a weather map for bird sounds. Stations around the world supply audio and video streams to BirdWeather where they are then analyzed by BirdNET and compared to eBird Grid data. NOTE: By using your BirdWeather Token, you are consenting to sharing your soundscapes and detections with BirdWeather.'**
  String get birdWeatherHelp;

  /// No description provided for @flickrHelp.
  ///
  /// In en, this message translates to:
  /// **'Set your Flickr API key to enable the display of bird images next to detections. \'Only search photos from this Flickr user\' allows filtering by a specific account email.'**
  String get flickrHelp;

  /// No description provided for @databaseLangHelp.
  ///
  /// In en, this message translates to:
  /// **'Only modify this at initial setup!'**
  String get databaseLangHelp;

  /// No description provided for @infoSiteHelp.
  ///
  /// In en, this message translates to:
  /// **'Select where to pull additional species info from. allaboutbirds.org is the default; ebird.org has more European species.'**
  String get infoSiteHelp;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @advancedSettingsSavedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Advanced settings saved successfully'**
  String get advancedSettingsSavedSuccessfully;

  /// No description provided for @privacyRecordings.
  ///
  /// In en, this message translates to:
  /// **'Recordings Privacy'**
  String get privacyRecordings;

  /// No description provided for @privacyThreshold.
  ///
  /// In en, this message translates to:
  /// **'Privacy Threshold [0, 99]:'**
  String get privacyThreshold;

  /// No description provided for @diskSpaceManagement.
  ///
  /// In en, this message translates to:
  /// **'Disk Space Management'**
  String get diskSpaceManagement;

  /// No description provided for @whenDiskIsFull.
  ///
  /// In en, this message translates to:
  /// **'When Disk is Full:'**
  String get whenDiskIsFull;

  /// No description provided for @purgeCapacity.
  ///
  /// In en, this message translates to:
  /// **'Purge capacity [% threshold]:'**
  String get purgeCapacity;

  /// No description provided for @maxFilesToKeepPerSpecies.
  ///
  /// In en, this message translates to:
  /// **'Max files to keep per species (0 = disable):'**
  String get maxFilesToKeepPerSpecies;

  /// No description provided for @audioSettings.
  ///
  /// In en, this message translates to:
  /// **'Audio Settings'**
  String get audioSettings;

  /// No description provided for @alsaInputCaptureDevice.
  ///
  /// In en, this message translates to:
  /// **'ALSA input capture device (Soundcard):'**
  String get alsaInputCaptureDevice;

  /// No description provided for @numberOfAudioChannels.
  ///
  /// In en, this message translates to:
  /// **'Number of audio channels to extract from:'**
  String get numberOfAudioChannels;

  /// No description provided for @overlap.
  ///
  /// In en, this message translates to:
  /// **'Overlap (sec) [0, 2.9]:'**
  String get overlap;

  /// No description provided for @audioFormat.
  ///
  /// In en, this message translates to:
  /// **'Audio Format:'**
  String get audioFormat;

  /// No description provided for @recordingLength.
  ///
  /// In en, this message translates to:
  /// **'Recording Length (sec):'**
  String get recordingLength;

  /// No description provided for @extractionLength.
  ///
  /// In en, this message translates to:
  /// **'Extraction Length (sec):'**
  String get extractionLength;

  /// No description provided for @rtspAudioSharing.
  ///
  /// In en, this message translates to:
  /// **'RTSP Audio Sharing'**
  String get rtspAudioSharing;

  /// No description provided for @shareLiveAudioStream.
  ///
  /// In en, this message translates to:
  /// **'RTSP Stream URL (Leave empty to disable)'**
  String get shareLiveAudioStream;

  /// No description provided for @playAudioStreamThroughWebUi.
  ///
  /// In en, this message translates to:
  /// **'Play audio stream through Web UI?'**
  String get playAudioStreamThroughWebUi;

  /// No description provided for @caddyPassword.
  ///
  /// In en, this message translates to:
  /// **'Caddy Password'**
  String get caddyPassword;

  /// No description provided for @appPassword.
  ///
  /// In en, this message translates to:
  /// **'App Password:'**
  String get appPassword;

  /// No description provided for @customLogoImage.
  ///
  /// In en, this message translates to:
  /// **'Custom Logo Image'**
  String get customLogoImage;

  /// No description provided for @customImageUrl.
  ///
  /// In en, this message translates to:
  /// **'Custom Image URL:'**
  String get customImageUrl;

  /// No description provided for @customImageTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom Image Title:'**
  String get customImageTitle;

  /// No description provided for @birdNetLiteModelSettings.
  ///
  /// In en, this message translates to:
  /// **'BirdNET-Lite Model Settings'**
  String get birdNetLiteModelSettings;

  /// No description provided for @confidenceThreshold.
  ///
  /// In en, this message translates to:
  /// **'Confidence threshold [0, 0.99]:'**
  String get confidenceThreshold;

  /// No description provided for @sensitivity.
  ///
  /// In en, this message translates to:
  /// **'Sensitivity [0.5, 1.5]:'**
  String get sensitivity;

  /// No description provided for @otherSettings.
  ///
  /// In en, this message translates to:
  /// **'Other Settings'**
  String get otherSettings;

  /// No description provided for @silenceUpdateIndicator.
  ///
  /// In en, this message translates to:
  /// **'Silence \"Update Available\" Indicator'**
  String get silenceUpdateIndicator;

  /// No description provided for @automaticUpdate.
  ///
  /// In en, this message translates to:
  /// **'Automatic Update'**
  String get automaticUpdate;

  /// No description provided for @saveRawSpectrograms.
  ///
  /// In en, this message translates to:
  /// **'Save Raw Spectrograms'**
  String get saveRawSpectrograms;

  /// No description provided for @generateLdfcsStandard.
  ///
  /// In en, this message translates to:
  /// **'LDFCS (Standard Thermal)'**
  String get generateLdfcsStandard;

  /// No description provided for @generateLdfcsIndices.
  ///
  /// In en, this message translates to:
  /// **'LDFCS (Acoustic Indices)'**
  String get generateLdfcsIndices;

  /// No description provided for @loggingLevels.
  ///
  /// In en, this message translates to:
  /// **'Logging Levels'**
  String get loggingLevels;

  /// No description provided for @birdnetRecordingService.
  ///
  /// In en, this message translates to:
  /// **'BirdNET Recording Service:'**
  String get birdnetRecordingService;

  /// No description provided for @spectrogramViewerService.
  ///
  /// In en, this message translates to:
  /// **'Spectrogram Viewer Service:'**
  String get spectrogramViewerService;

  /// No description provided for @liveAudioStreamService.
  ///
  /// In en, this message translates to:
  /// **'Live Audio Stream Service:'**
  String get liveAudioStreamService;

  /// No description provided for @speciesListsManagement.
  ///
  /// In en, this message translates to:
  /// **'Species Lists Management'**
  String get speciesListsManagement;

  /// No description provided for @inclusion.
  ///
  /// In en, this message translates to:
  /// **'Inclusion'**
  String get inclusion;

  /// No description provided for @exclusion.
  ///
  /// In en, this message translates to:
  /// **'Exclusion'**
  String get exclusion;

  /// No description provided for @whitelist.
  ///
  /// In en, this message translates to:
  /// **'Whitelist'**
  String get whitelist;

  /// No description provided for @speciesAlreadyInList.
  ///
  /// In en, this message translates to:
  /// **'Species already present in the list'**
  String get speciesAlreadyInList;

  /// No description provided for @listSavedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'List saved successfully'**
  String get listSavedSuccessfully;

  /// No description provided for @errorSavingList.
  ///
  /// In en, this message translates to:
  /// **'Error while saving the list'**
  String get errorSavingList;

  /// No description provided for @errorLoadingList.
  ///
  /// In en, this message translates to:
  /// **'Error loading the list:\\n{error}'**
  String errorLoadingList(String error);

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @searchSpeciesHint.
  ///
  /// In en, this message translates to:
  /// **'Search species (e.g. Turdus merula_Common Blackbird)'**
  String get searchSpeciesHint;

  /// No description provided for @loadingSpecies.
  ///
  /// In en, this message translates to:
  /// **'Loading species...'**
  String get loadingSpecies;

  /// No description provided for @errorLoadingSpecies.
  ///
  /// In en, this message translates to:
  /// **'Error loading species'**
  String get errorLoadingSpecies;

  /// No description provided for @noSpeciesInThisList.
  ///
  /// In en, this message translates to:
  /// **'No species in this list.'**
  String get noSpeciesInThisList;

  /// No description provided for @removeFromList.
  ///
  /// In en, this message translates to:
  /// **'Remove from list'**
  String get removeFromList;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @loginRequired.
  ///
  /// In en, this message translates to:
  /// **'Login required for this action'**
  String get loginRequired;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Authentication'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your credentials to access protected features.'**
  String get loginSubtitle;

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

  /// No description provided for @loginEmptyError.
  ///
  /// In en, this message translates to:
  /// **'Please enter username and password'**
  String get loginEmptyError;

  /// No description provided for @loginInvalidError.
  ///
  /// In en, this message translates to:
  /// **'Invalid credentials'**
  String get loginInvalidError;

  /// No description provided for @authenticated.
  ///
  /// In en, this message translates to:
  /// **'Authenticated'**
  String get authenticated;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @loggedInMessage.
  ///
  /// In en, this message translates to:
  /// **'You are currently authenticated.'**
  String get loggedInMessage;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @audioStream.
  ///
  /// In en, this message translates to:
  /// **'Audio Stream'**
  String get audioStream;

  /// No description provided for @pressPlayToListen.
  ///
  /// In en, this message translates to:
  /// **'Press play to listen'**
  String get pressPlayToListen;

  /// No description provided for @loginToStart.
  ///
  /// In en, this message translates to:
  /// **'Log in with 🔒 to start'**
  String get loginToStart;

  /// No description provided for @streamRequiresAuth.
  ///
  /// In en, this message translates to:
  /// **'The stream requires authentication. Tap the 🔒 icon in the top right to log in.'**
  String get streamRequiresAuth;

  /// No description provided for @liveAudioFootnote.
  ///
  /// In en, this message translates to:
  /// **'BirdNET-Pi Live Audio'**
  String get liveAudioFootnote;

  /// No description provided for @unmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get unmute;

  /// No description provided for @mute.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get mute;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @autoRefresh.
  ///
  /// In en, this message translates to:
  /// **'Auto-refresh'**
  String get autoRefresh;

  /// No description provided for @pressPlaySpectrogram.
  ///
  /// In en, this message translates to:
  /// **'Press ▶ to view the spectrogram'**
  String get pressPlaySpectrogram;

  /// No description provided for @pressPlayRealtimeSpectrogram.
  ///
  /// In en, this message translates to:
  /// **'Press ▶ to start the real-time spectrogram'**
  String get pressPlayRealtimeSpectrogram;

  /// No description provided for @loginThenPlay.
  ///
  /// In en, this message translates to:
  /// **'Log in with 🔒 then press ▶'**
  String get loginThenPlay;

  /// No description provided for @currentAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Current Analyzing'**
  String get currentAnalyzing;

  /// No description provided for @accessRestricted.
  ///
  /// In en, this message translates to:
  /// **'Access restricted'**
  String get accessRestricted;

  /// No description provided for @loginToAccessSection.
  ///
  /// In en, this message translates to:
  /// **'Log in to access this section.'**
  String get loginToAccessSection;

  /// No description provided for @iframeNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Iframes are strictly supported on the web version.'**
  String get iframeNotSupported;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @otherUtilities.
  ///
  /// In en, this message translates to:
  /// **'Other Utilities'**
  String get otherUtilities;

  /// No description provided for @liveSeconds.
  ///
  /// In en, this message translates to:
  /// **'LIVE · {seconds}s'**
  String liveSeconds(int seconds);

  /// No description provided for @spectrogramNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Spectrogram not available'**
  String get spectrogramNotAvailable;

  /// No description provided for @ebirdCountIdentifier.
  ///
  /// In en, this message translates to:
  /// **'N°'**
  String get ebirdCountIdentifier;

  /// No description provided for @ebirdCountDefault.
  ///
  /// In en, this message translates to:
  /// **'X'**
  String get ebirdCountDefault;

  /// No description provided for @ebirdProtocolStationary.
  ///
  /// In en, this message translates to:
  /// **'Stationary'**
  String get ebirdProtocolStationary;

  /// No description provided for @ebirdProtocolIncidental.
  ///
  /// In en, this message translates to:
  /// **'Incidental'**
  String get ebirdProtocolIncidental;

  /// No description provided for @ebirdProtocolNFC.
  ///
  /// In en, this message translates to:
  /// **'P54'**
  String get ebirdProtocolNFC;

  /// No description provided for @tooltipRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get tooltipRefresh;

  /// No description provided for @tooltipStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get tooltipStop;

  /// No description provided for @tooltipStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get tooltipStart;

  /// No description provided for @tooltipRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get tooltipRestart;

  /// No description provided for @systemInfo.
  ///
  /// In en, this message translates to:
  /// **'System Info'**
  String get systemInfo;

  /// No description provided for @fileManager.
  ///
  /// In en, this message translates to:
  /// **'File Manager'**
  String get fileManager;

  /// No description provided for @databaseMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Database Maintenance'**
  String get databaseMaintenance;

  /// No description provided for @webTerminal.
  ///
  /// In en, this message translates to:
  /// **'Web Terminal'**
  String get webTerminal;

  /// No description provided for @tooltipOpenMenu.
  ///
  /// In en, this message translates to:
  /// **'Open menu'**
  String get tooltipOpenMenu;

  /// No description provided for @tooltipRefreshData.
  ///
  /// In en, this message translates to:
  /// **'Refresh data'**
  String get tooltipRefreshData;

  /// No description provided for @tooltipPreviousDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get tooltipPreviousDay;

  /// No description provided for @tooltipNextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get tooltipNextDay;

  /// No description provided for @tooltipPreviousWeek.
  ///
  /// In en, this message translates to:
  /// **'Previous week'**
  String get tooltipPreviousWeek;

  /// No description provided for @tooltipNextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get tooltipNextWeek;

  /// No description provided for @tooltipDeleteRecording.
  ///
  /// In en, this message translates to:
  /// **'Delete recording'**
  String get tooltipDeleteRecording;

  /// No description provided for @tooltipClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get tooltipClearSearch;

  /// No description provided for @tooltipCloseSearch.
  ///
  /// In en, this message translates to:
  /// **'Close search'**
  String get tooltipCloseSearch;

  /// No description provided for @tooltipSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get tooltipSearch;

  /// No description provided for @tooltipPlay.
  ///
  /// In en, this message translates to:
  /// **'Play audio'**
  String get tooltipPlay;

  /// No description provided for @tooltipPickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get tooltipPickDate;

  /// No description provided for @passwordOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty if not set'**
  String get passwordOptionalHint;

  /// No description provided for @systemStatus.
  ///
  /// In en, this message translates to:
  /// **'System Status'**
  String get systemStatus;

  /// No description provided for @sysInfoUptime.
  ///
  /// In en, this message translates to:
  /// **'Uptime'**
  String get sysInfoUptime;

  /// No description provided for @sysInfoDisk.
  ///
  /// In en, this message translates to:
  /// **'Disk'**
  String get sysInfoDisk;

  /// No description provided for @sysInfoMemory.
  ///
  /// In en, this message translates to:
  /// **'Memory'**
  String get sysInfoMemory;

  /// No description provided for @sysInfoCpuTemp.
  ///
  /// In en, this message translates to:
  /// **'CPU Temp'**
  String get sysInfoCpuTemp;

  /// No description provided for @sysInfoBranch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get sysInfoBranch;

  /// No description provided for @sysInfoCommitsBehind.
  ///
  /// In en, this message translates to:
  /// **'{count} commits behind'**
  String sysInfoCommitsBehind(int count);

  /// No description provided for @sysInfoLoadingError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load system info.'**
  String get sysInfoLoadingError;

  /// No description provided for @enable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get enable;

  /// No description provided for @disable.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get disable;

  /// No description provided for @weekStr.
  ///
  /// In en, this message translates to:
  /// **'Week {weekNumber} - {year}'**
  String weekStr(int weekNumber, int year);

  /// No description provided for @groupBySpecies.
  ///
  /// In en, this message translates to:
  /// **'Group by Species'**
  String get groupBySpecies;

  /// No description provided for @groupByTime.
  ///
  /// In en, this message translates to:
  /// **'Group by Time'**
  String get groupByTime;

  /// No description provided for @readOnWikipedia.
  ///
  /// In en, this message translates to:
  /// **'Read on Wikipedia'**
  String get readOnWikipedia;

  /// No description provided for @loadingWikipedia.
  ///
  /// In en, this message translates to:
  /// **'Loading information from Wikipedia...'**
  String get loadingWikipedia;

  /// No description provided for @noWikipediaInfo.
  ///
  /// In en, this message translates to:
  /// **'No information found on Wikipedia for this species.'**
  String get noWikipediaInfo;

  /// No description provided for @searchSpecies.
  ///
  /// In en, this message translates to:
  /// **'Search species...'**
  String get searchSpecies;

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResultsFound;

  /// No description provided for @noSpeciesDetected.
  ///
  /// In en, this message translates to:
  /// **'No species detected'**
  String get noSpeciesDetected;

  /// No description provided for @species.
  ///
  /// In en, this message translates to:
  /// **'Species'**
  String get species;

  /// No description provided for @detections.
  ///
  /// In en, this message translates to:
  /// **'Detections'**
  String get detections;

  /// No description provided for @maxConfidence.
  ///
  /// In en, this message translates to:
  /// **'Max Confidence'**
  String get maxConfidence;

  /// No description provided for @topSpecies.
  ///
  /// In en, this message translates to:
  /// **'Top species'**
  String get topSpecies;

  /// No description provided for @fromDate.
  ///
  /// In en, this message translates to:
  /// **'From Date'**
  String get fromDate;

  /// No description provided for @toDate.
  ///
  /// In en, this message translates to:
  /// **'To Date'**
  String get toDate;

  /// No description provided for @fromTime.
  ///
  /// In en, this message translates to:
  /// **'From Time'**
  String get fromTime;

  /// No description provided for @toTime.
  ///
  /// In en, this message translates to:
  /// **'To Time'**
  String get toTime;

  /// No description provided for @byPeriod.
  ///
  /// In en, this message translates to:
  /// **'By Period'**
  String get byPeriod;

  /// No description provided for @selectSpecies.
  ///
  /// In en, this message translates to:
  /// **'Select Species'**
  String get selectSpecies;

  /// No description provided for @allSpecies.
  ///
  /// In en, this message translates to:
  /// **'All Species'**
  String get allSpecies;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @occurrenceCount.
  ///
  /// In en, this message translates to:
  /// **'n. {count}'**
  String occurrenceCount(int count);

  /// No description provided for @firstSeen.
  ///
  /// In en, this message translates to:
  /// **'First Seen (All Time)'**
  String get firstSeen;

  /// No description provided for @lastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last Seen (All Time)'**
  String get lastSeen;

  /// No description provided for @firstSeenPeriod.
  ///
  /// In en, this message translates to:
  /// **'First Seen (Period)'**
  String get firstSeenPeriod;

  /// No description provided for @lastSeenPeriod.
  ///
  /// In en, this message translates to:
  /// **'Last Seen (Period)'**
  String get lastSeenPeriod;

  /// No description provided for @thirtyDaysTrend.
  ///
  /// In en, this message translates to:
  /// **'30 Days Trend'**
  String get thirtyDaysTrend;

  /// No description provided for @avgConfidence.
  ///
  /// In en, this message translates to:
  /// **'Avg Conf'**
  String get avgConfidence;

  /// No description provided for @mySpecies.
  ///
  /// In en, this message translates to:
  /// **'My Species'**
  String get mySpecies;

  /// No description provided for @bestDetection.
  ///
  /// In en, this message translates to:
  /// **'Best Detection'**
  String get bestDetection;

  /// No description provided for @externalInfoLink.
  ///
  /// In en, this message translates to:
  /// **'External Info'**
  String get externalInfoLink;

  /// No description provided for @includedListInfo.
  ///
  /// In en, this message translates to:
  /// **'Warning! If this list contains ANY species, the system will ONLY recognize those species. Keep this list EMPTY unless you are ONLY interested in detecting specific species.'**
  String get includedListInfo;

  /// No description provided for @excludedListInfo.
  ///
  /// In en, this message translates to:
  /// **'Once the desired species has been highlighted, click it and then click ADD to have it excluded.'**
  String get excludedListInfo;

  /// No description provided for @whitelistInfo.
  ///
  /// In en, this message translates to:
  /// **'Once the desired species has been highlighted, click it and then click ADD to have it whitelisted. This species will be detected even if below the Species Occurrence Frequency Threshold defined in the settings. This is not a recommended way of working : it is preferable to first try first both Species Occurrence models (v1 and v2.4).'**
  String get whitelistInfo;

  /// No description provided for @overnightRange.
  ///
  /// In en, this message translates to:
  /// **'Night range (crosses midnight)'**
  String get overnightRange;

  /// No description provided for @resetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get resetFilters;

  /// No description provided for @invalidValueRange.
  ///
  /// In en, this message translates to:
  /// **'Value must be between {min} and {max}'**
  String invalidValueRange(num min, num max);

  /// No description provided for @speciesListTester.
  ///
  /// In en, this message translates to:
  /// **'Species List Tester'**
  String get speciesListTester;

  /// No description provided for @previewSpeciesList.
  ///
  /// In en, this message translates to:
  /// **'Preview Species List'**
  String get previewSpeciesList;

  /// No description provided for @threshold.
  ///
  /// In en, this message translates to:
  /// **'Threshold:'**
  String get threshold;

  /// No description provided for @sfThreshHelpExtended.
  ///
  /// In en, this message translates to:
  /// **'This value is used by the model to constrain the list of possible species that it will try to detect, given the minimum occurrence frequency. A 0.03 threshold means that for a species to be included in this list, it needs to, on average, be seen on at least 3% of historically submitted eBird checklists for your given lat/lon/current week of year. So, the lower the threshold, the rarer the species it will include.\n\n[In-depth technical write-up here](https://github.com/kahst/BirdNET-Analyzer/discussions/234)'**
  String get sfThreshHelpExtended;

  /// No description provided for @sfThreshTesterHint.
  ///
  /// In en, this message translates to:
  /// **'If you\'d like to tinker with this threshold value and see which species make it onto the list, you can use the Species List Tester tool below.'**
  String get sfThreshTesterHint;

  /// No description provided for @sfThreshTesterLegacyHint.
  ///
  /// In en, this message translates to:
  /// **'Please click \"Update Settings\" at the very bottom of this page to install the appropriate label file, then come back here and you\'ll be able to use the Species List Tester.'**
  String get sfThreshTesterLegacyHint;

  /// No description provided for @appriseConfigHelp.
  ///
  /// In en, this message translates to:
  /// **'Apprise Notifications can be setup and enabled for 90+ notification services. Each service should be on its own line.\n\n**Examples:**\n- `mailto://<user>:<password>@gmail.com`\n- `tgram://<bot_token>/<chat_id>`\n- `discord://<WebhookID>/<WebhookToken>`\n\n[Full Apprise Wiki](https://github.com/caronc/apprise/wiki)'**
  String get appriseConfigHelp;

  /// No description provided for @notificationVarsHelp.
  ///
  /// In en, this message translates to:
  /// **'You can use the following variables in your title and body:\n\n- `\$sciname`: Scientific Name\n- `\$comname`: Common Name\n- `\$confidencepct`: Confidence score as percentage\n- `\$listenurl`: Link to the detection\n- `\$date`, `\$time`, `\$week`: Date/Time info\n- `\$image`: Species image\n- `\$reason`: Reason for notification'**
  String get notificationVarsHelp;

  /// No description provided for @excludeSpeciesHelp.
  ///
  /// In en, this message translates to:
  /// **'Exclude these species from notifications (comma separated common names). Example: `Mourning Dove,American Crow`.'**
  String get excludeSpeciesHelp;

  /// No description provided for @includeSpeciesHelp.
  ///
  /// In en, this message translates to:
  /// **'ONLY notify for these species (comma separated common names).'**
  String get includeSpeciesHelp;

  /// No description provided for @serverUrl.
  ///
  /// In en, this message translates to:
  /// **'Server URL'**
  String get serverUrl;

  /// No description provided for @pleaseEnterUrl.
  ///
  /// In en, this message translates to:
  /// **'Please enter a server URL'**
  String get pleaseEnterUrl;

  /// No description provided for @serverUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Server unreachable. Please check the address and try again.'**
  String get serverUnreachable;

  /// No description provided for @welcomeToBirdNetPi.
  ///
  /// In en, this message translates to:
  /// **'Welcome to BirdNET-Pi'**
  String get welcomeToBirdNetPi;

  /// No description provided for @enterServerUrlDescription.
  ///
  /// In en, this message translates to:
  /// **'To get started, please enter the URL of your BirdNET-Pi server.'**
  String get enterServerUrlDescription;

  /// No description provided for @connect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get connect;

  /// No description provided for @serverUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Server updated successfully!'**
  String get serverUpdatedSuccessfully;

  /// No description provided for @serverInformation.
  ///
  /// In en, this message translates to:
  /// **'Server Information'**
  String get serverInformation;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get noData;

  /// No description provided for @trends.
  ///
  /// In en, this message translates to:
  /// **'Trends'**
  String get trends;

  /// No description provided for @selectSpeciesToViewTrends.
  ///
  /// In en, this message translates to:
  /// **'Select a species to view trends'**
  String get selectSpeciesToViewTrends;

  /// No description provided for @speciesDetailsError.
  ///
  /// In en, this message translates to:
  /// **'Species details error: {error}'**
  String speciesDetailsError(String error);

  /// No description provided for @fromLabel.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get fromLabel;

  /// No description provided for @toLabel.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get toLabel;

  /// No description provided for @exportMenuLabel.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get exportMenuLabel;

  /// No description provided for @exportDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get exportDataTitle;

  /// No description provided for @ebirdExportDesc.
  ///
  /// In en, this message translates to:
  /// **'Guided flow to submit checklists.'**
  String get ebirdExportDesc;

  /// No description provided for @csvExport.
  ///
  /// In en, this message translates to:
  /// **'Export to CSV'**
  String get csvExport;

  /// No description provided for @csvExportDesc.
  ///
  /// In en, this message translates to:
  /// **'Raw data filtered by date and species.'**
  String get csvExportDesc;

  /// No description provided for @audioZipExport.
  ///
  /// In en, this message translates to:
  /// **'Daily Audio Export'**
  String get audioZipExport;

  /// No description provided for @audioZipExportDesc.
  ///
  /// In en, this message translates to:
  /// **'Request a zip of all recordings.'**
  String get audioZipExportDesc;

  /// No description provided for @zipManager.
  ///
  /// In en, this message translates to:
  /// **'Zip Management'**
  String get zipManager;

  /// No description provided for @zipManagerDesc.
  ///
  /// In en, this message translates to:
  /// **'Download or delete zip files on the server.'**
  String get zipManagerDesc;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get endDate;

  /// No description provided for @filterBySpeciesOptional.
  ///
  /// In en, this message translates to:
  /// **'Filter by Species (Optional)'**
  String get filterBySpeciesOptional;

  /// No description provided for @selectedSpecies.
  ///
  /// In en, this message translates to:
  /// **'Selected Species'**
  String get selectedSpecies;

  /// No description provided for @emptyIncludeAllSpecies.
  ///
  /// In en, this message translates to:
  /// **'* If empty: includes all species'**
  String get emptyIncludeAllSpecies;

  /// No description provided for @executeExport.
  ///
  /// In en, this message translates to:
  /// **'EXECUTE EXPORT'**
  String get executeExport;

  /// No description provided for @chooseFullDayText.
  ///
  /// In en, this message translates to:
  /// **'Choose the day for which you want to export recordings:'**
  String get chooseFullDayText;

  /// No description provided for @requestZipGeneration.
  ///
  /// In en, this message translates to:
  /// **'REQUEST ZIP GENERATION'**
  String get requestZipGeneration;

  /// No description provided for @zipGenerationWarning.
  ///
  /// In en, this message translates to:
  /// **'* The operation may take minutes. You can download the zip from the \"Zip Management\" section.'**
  String get zipGenerationWarning;

  /// No description provided for @zipGenerationStarted.
  ///
  /// In en, this message translates to:
  /// **'ZIP generation started. It will be available in the Zip Manager section.'**
  String get zipGenerationStarted;

  /// No description provided for @refreshList.
  ///
  /// In en, this message translates to:
  /// **'Refresh List'**
  String get refreshList;

  /// No description provided for @downloadZip.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get downloadZip;

  /// No description provided for @filterSpecies.
  ///
  /// In en, this message translates to:
  /// **'Filter Species'**
  String get filterSpecies;

  /// No description provided for @allSpeciesWillBeExported.
  ///
  /// In en, this message translates to:
  /// **'All species will be exported.'**
  String get allSpeciesWillBeExported;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get export;

  /// No description provided for @hourlyDistributionDetections.
  ///
  /// In en, this message translates to:
  /// **'Hourly Distribution (Detections)'**
  String get hourlyDistributionDetections;

  /// No description provided for @dayNightWeatherProfile.
  ///
  /// In en, this message translates to:
  /// **'Day vs Night Profile (Weather)'**
  String get dayNightWeatherProfile;

  /// No description provided for @dailyDetections.
  ///
  /// In en, this message translates to:
  /// **'Daily Detections'**
  String get dailyDetections;

  /// No description provided for @temperatureUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Temperature (°C)'**
  String get temperatureUnitLabel;

  /// No description provided for @windSpeedUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Wind Speed (km/h)'**
  String get windSpeedUnitLabel;

  /// No description provided for @densityMapSunInfo.
  ///
  /// In en, this message translates to:
  /// **'Density Map (Hourly / Daily) with Sunrise and Sunset'**
  String get densityMapSunInfo;

  /// No description provided for @externalSheet.
  ///
  /// In en, this message translates to:
  /// **'External Sheet'**
  String get externalSheet;

  /// No description provided for @totalAllTime.
  ///
  /// In en, this message translates to:
  /// **'Total (All time)'**
  String get totalAllTime;

  /// No description provided for @detectionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Detections'**
  String get detectionsLabel;

  /// No description provided for @maxConfidenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Max Confidence'**
  String get maxConfidenceLabel;

  /// No description provided for @averageConfidenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Avg Confidence'**
  String get averageConfidenceLabel;

  /// No description provided for @dayLegend.
  ///
  /// In en, this message translates to:
  /// **'Day ☀️'**
  String get dayLegend;

  /// No description provided for @nightLegend.
  ///
  /// In en, this message translates to:
  /// **'Night 🌙'**
  String get nightLegend;

  /// No description provided for @weatherClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get weatherClear;

  /// No description provided for @weatherCloudy.
  ///
  /// In en, this message translates to:
  /// **'Cloudy'**
  String get weatherCloudy;

  /// No description provided for @weatherFog.
  ///
  /// In en, this message translates to:
  /// **'Fog'**
  String get weatherFog;

  /// No description provided for @weatherRain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get weatherRain;

  /// No description provided for @weatherSnow.
  ///
  /// In en, this message translates to:
  /// **'Snow'**
  String get weatherSnow;

  /// No description provided for @weatherThunderstorm.
  ///
  /// In en, this message translates to:
  /// **'Thunderstorm'**
  String get weatherThunderstorm;

  /// No description provided for @loadingAudioLabel.
  ///
  /// In en, this message translates to:
  /// **'Loading audio...'**
  String get loadingAudioLabel;

  /// No description provided for @errorLoadingAudioLabel.
  ///
  /// In en, this message translates to:
  /// **'Error loading audio'**
  String get errorLoadingAudioLabel;

  /// No description provided for @detectionsTotal.
  ///
  /// In en, this message translates to:
  /// **'Detections'**
  String get detectionsTotal;

  /// No description provided for @ebirdExportError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while requesting ZIP generation.'**
  String get ebirdExportError;

  /// No description provided for @temperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get temperature;

  /// No description provided for @wind.
  ///
  /// In en, this message translates to:
  /// **'Wind'**
  String get wind;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get notAvailable;

  /// No description provided for @ldfcsStandardTitle.
  ///
  /// In en, this message translates to:
  /// **'Long-duration Spectrogram (Standard)'**
  String get ldfcsStandardTitle;

  /// No description provided for @ldfcsIndicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Long-duration Spectrogram (Acoustic Indices)'**
  String get ldfcsIndicesTitle;

  /// No description provided for @ldfcsDescription.
  ///
  /// In en, this message translates to:
  /// **'24-hour recording visualization'**
  String get ldfcsDescription;

  /// No description provided for @weeklyLdfcsStandard.
  ///
  /// In en, this message translates to:
  /// **'Weekly LDFCS (Standard)'**
  String get weeklyLdfcsStandard;

  /// No description provided for @weeklyLdfcsIndices.
  ///
  /// In en, this message translates to:
  /// **'Weekly LDFCS (Acoustic Indices)'**
  String get weeklyLdfcsIndices;

  /// Monthly LDFCS title
  ///
  /// In en, this message translates to:
  /// **'Monthly LDFCS (Standard)'**
  String get monthlyLdfcsStandard;

  /// Monthly LDFCS acoustic indices title
  ///
  /// In en, this message translates to:
  /// **'Monthly LDFCS (Acoustic Indices)'**
  String get monthlyLdfcsIndices;

  /// No description provided for @dailyInsightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Insights'**
  String get dailyInsightsTitle;

  /// No description provided for @weeklyInsightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly Insights'**
  String get weeklyInsightsTitle;

  /// No description provided for @monthlyInsightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly Insights'**
  String get monthlyInsightsTitle;

  /// No description provided for @hourlyActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Hourly Activity'**
  String get hourlyActivityTitle;

  /// No description provided for @speciesDiversityTitle.
  ///
  /// In en, this message translates to:
  /// **'Species Diversity'**
  String get speciesDiversityTitle;

  /// No description provided for @others.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get others;

  /// No description provided for @detShort.
  ///
  /// In en, this message translates to:
  /// **'DET'**
  String get detShort;

  /// No description provided for @backupRestore.
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore'**
  String get backupRestore;

  /// No description provided for @backupRestoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage database and recordings backups.'**
  String get backupRestoreSubtitle;

  /// No description provided for @backup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backup;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @createBackup.
  ///
  /// In en, this message translates to:
  /// **'Create New Backup'**
  String get createBackup;

  /// No description provided for @generatingBackup.
  ///
  /// In en, this message translates to:
  /// **'Generating backup...'**
  String get generatingBackup;

  /// No description provided for @availableBackups.
  ///
  /// In en, this message translates to:
  /// **'Available Backups'**
  String get availableBackups;

  /// No description provided for @noBackupsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No backups available'**
  String get noBackupsAvailable;

  /// No description provided for @backupCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get backupCompleted;

  /// No description provided for @downloadBackup.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get downloadBackup;

  /// No description provided for @restoreBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore Backup'**
  String get restoreBackup;

  /// No description provided for @backupSize.
  ///
  /// In en, this message translates to:
  /// **'Size: {size}'**
  String backupSize(String size);

  /// No description provided for @backupWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning: Generating the backup may take several minutes.'**
  String get backupWarning;

  /// No description provided for @restoreWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning: Restoring will overwrite current data and restart services.'**
  String get restoreWarning;

  /// No description provided for @selectBackupFile.
  ///
  /// In en, this message translates to:
  /// **'Select backup file (.tar)'**
  String get selectBackupFile;

  /// No description provided for @restoreStarted.
  ///
  /// In en, this message translates to:
  /// **'Restore started. The system will restart shortly.'**
  String get restoreStarted;

  /// No description provided for @errorRestoring.
  ///
  /// In en, this message translates to:
  /// **'Error during restoration.'**
  String get errorRestoring;

  /// No description provided for @restoreFtpInstructions.
  ///
  /// In en, this message translates to:
  /// **'Note: For large backup files, it is recommended to upload the archive manually via FTP/SFTP to the /home/[user]/BirdSongs/Restore/restore.tar directory before clicking start.'**
  String get restoreFtpInstructions;

  /// No description provided for @uploadCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel Upload'**
  String get uploadCancel;

  /// No description provided for @ldfcsImagesAvailable.
  ///
  /// In en, this message translates to:
  /// **'{count} images available'**
  String ldfcsImagesAvailable(int count);

  /// No description provided for @chartDataNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Chart data not available'**
  String get chartDataNotAvailable;

  /// No description provided for @errorDeletingBackup.
  ///
  /// In en, this message translates to:
  /// **'Error while deleting: {error}'**
  String errorDeletingBackup(String error);

  /// No description provided for @confirmDeleteBackup.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this backup?'**
  String get confirmDeleteBackup;

  /// No description provided for @selectValidTarFile.
  ///
  /// In en, this message translates to:
  /// **'Please select a valid .tar file'**
  String get selectValidTarFile;

  /// No description provided for @uploadCancelled.
  ///
  /// In en, this message translates to:
  /// **'Upload cancelled'**
  String get uploadCancelled;

  /// No description provided for @errorUploadingBackup.
  ///
  /// In en, this message translates to:
  /// **'Error during upload: {error}'**
  String errorUploadingBackup(String error);

  /// No description provided for @validationContent.
  ///
  /// In en, this message translates to:
  /// **'Validation content:'**
  String get validationContent;

  /// No description provided for @startRestore.
  ///
  /// In en, this message translates to:
  /// **'START RESTORE'**
  String get startRestore;

  /// No description provided for @fullscreenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen'**
  String get fullscreenTooltip;

  /// No description provided for @deleteArchiveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete archive'**
  String get deleteArchiveTooltip;

  /// No description provided for @gain.
  ///
  /// In en, this message translates to:
  /// **'Gain'**
  String get gain;

  /// No description provided for @delayLabel.
  ///
  /// In en, this message translates to:
  /// **'Delay'**
  String get delayLabel;

  /// No description provided for @downloadError.
  ///
  /// In en, this message translates to:
  /// **'Download error'**
  String get downloadError;

  /// No description provided for @startingRestore.
  ///
  /// In en, this message translates to:
  /// **'Starting restore...'**
  String get startingRestore;

  /// No description provided for @geomodelV3Info.
  ///
  /// In en, this message translates to:
  /// **'Uses BirdNET+ Geomodel V3.0 for location & week species filtering'**
  String get geomodelV3Info;

  /// No description provided for @v3ExtraClassesTitle.
  ///
  /// In en, this message translates to:
  /// **'Additional classes (BirdNET+ V3.0)'**
  String get v3ExtraClassesTitle;

  /// No description provided for @v3ExtraClassesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Birds (Aves) are always enabled. Select any additional sound classes to detect:'**
  String get v3ExtraClassesSubtitle;

  /// No description provided for @taxonAmphibia.
  ///
  /// In en, this message translates to:
  /// **'Amphibians'**
  String get taxonAmphibia;

  /// No description provided for @taxonInsecta.
  ///
  /// In en, this message translates to:
  /// **'Insects'**
  String get taxonInsecta;

  /// No description provided for @taxonMammalia.
  ///
  /// In en, this message translates to:
  /// **'Mammals'**
  String get taxonMammalia;

  /// No description provided for @taxonReptilia.
  ///
  /// In en, this message translates to:
  /// **'Reptiles'**
  String get taxonReptilia;

  /// No description provided for @taxonActinopterygii.
  ///
  /// In en, this message translates to:
  /// **'Fish'**
  String get taxonActinopterygii;

  /// No description provided for @taxonArachnida.
  ///
  /// In en, this message translates to:
  /// **'Arachnids'**
  String get taxonArachnida;

  /// No description provided for @taxonAnthropogenic.
  ///
  /// In en, this message translates to:
  /// **'Anthropogenic'**
  String get taxonAnthropogenic;

  /// No description provided for @taxonGeophony.
  ///
  /// In en, this message translates to:
  /// **'Geophony (Fire)'**
  String get taxonGeophony;

  /// No description provided for @taxonMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get taxonMusic;

  /// No description provided for @v3ChunkDuration.
  ///
  /// In en, this message translates to:
  /// **'Chunk Duration (seconds)'**
  String get v3ChunkDuration;

  /// No description provided for @v3ChunkDurationHelp.
  ///
  /// In en, this message translates to:
  /// **'Audio window length analyzed by BirdNET+ V3.0. 3s gives higher temporal resolution; 5s reduces CPU usage by ~40% on 15s recordings (fewer chunks per file).'**
  String get v3ChunkDurationHelp;

  /// No description provided for @v3Threads.
  ///
  /// In en, this message translates to:
  /// **'CPU Threads'**
  String get v3Threads;

  /// No description provided for @v3ThreadsHelp.
  ///
  /// In en, this message translates to:
  /// **'Number of CPU threads used by the BirdNET+ V3.0 TFLite interpreter. On Raspberry Pi 4, 2 threads (or 1 for minimum heat/load) offers the best efficiency without saturating all 4 cores.'**
  String get v3ThreadsHelp;

  /// No description provided for @wpVocalizationEnabled.
  ///
  /// In en, this message translates to:
  /// **'WP Vocalization Tagging (Song / Flight Call / Call)'**
  String get wpVocalizationEnabled;

  /// No description provided for @wpVocalizationEnabledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Uses the Western Palearctic ONNX cap on BirdNET+ V3.0 embeddings to tag detections as Song, Flight Call, or Call without altering species totals.'**
  String get wpVocalizationEnabledSubtitle;

  /// No description provided for @wpVocMinConf.
  ///
  /// In en, this message translates to:
  /// **'Vocalization Min Confidence [0.35 - 0.95]'**
  String get wpVocMinConf;

  /// No description provided for @wpVocMinConfHelp.
  ///
  /// In en, this message translates to:
  /// **'Minimum probability required to assign a vocalization tag (Song, Flight Call, Call). Below this threshold the detection is saved without a vocalization label (recommended: 0.65).'**
  String get wpVocMinConfHelp;

  /// No description provided for @vocalizationSong.
  ///
  /// In en, this message translates to:
  /// **'Song'**
  String get vocalizationSong;

  /// No description provided for @vocalizationFlightCall.
  ///
  /// In en, this message translates to:
  /// **'Flight Call'**
  String get vocalizationFlightCall;

  /// No description provided for @vocalizationCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get vocalizationCall;

  /// No description provided for @vocalizationAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get vocalizationAll;

  /// No description provided for @vocalizationUnclassified.
  ///
  /// In en, this message translates to:
  /// **'Unclassified'**
  String get vocalizationUnclassified;

  /// No description provided for @vocalizationsInPeriod.
  ///
  /// In en, this message translates to:
  /// **'Vocalizations in period'**
  String get vocalizationsInPeriod;

  /// No description provided for @timelineTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get timelineTotal;

  /// No description provided for @timelineByVocalization.
  ///
  /// In en, this message translates to:
  /// **'By vocalization'**
  String get timelineByVocalization;

  /// No description provided for @geoFilterEnabled.
  ///
  /// In en, this message translates to:
  /// **'Geographic & Seasonal Filter (Geomodel)'**
  String get geoFilterEnabled;

  /// No description provided for @geoFilterEnabledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Filter detections using your coordinates and week of the year. Turn off to bypass the range model while keeping real coordinates for weather, sunrise/sunset, and exports.'**
  String get geoFilterEnabledSubtitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'bg',
    'de',
    'el',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'hr',
    'id',
    'it',
    'ja',
    'nl',
    'no',
    'pl',
    'pt',
    'ro',
    'ru',
    'sl',
    'sv',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bg':
      return AppLocalizationsBg();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'hr':
      return AppLocalizationsHr();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'nl':
      return AppLocalizationsNl();
    case 'no':
      return AppLocalizationsNo();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sl':
      return AppLocalizationsSl();
    case 'sv':
      return AppLocalizationsSv();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
