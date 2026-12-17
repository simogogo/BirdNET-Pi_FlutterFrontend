// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'BirdNET-Pi';

  @override
  String get birdMonitoring => 'Fågelövervakning';

  @override
  String get home => 'Hem';

  @override
  String get today => 'Idag';

  @override
  String get recordings => 'Inspelningar';

  @override
  String get liveStream => 'Liveström';

  @override
  String get liveSpectrogram => 'Livespektrogram';

  @override
  String get speciesManagement => 'ARTFÖRVALTNING';

  @override
  String get inclusionList => 'Inkluderingslista';

  @override
  String get exclusionList => 'Exkluderingslista';

  @override
  String get analysisLog => 'Analyslogg';

  @override
  String get openWebInterface => 'Öppna webbgränssnitt';

  @override
  String get loadingLiveSpectrogram => 'Laddar livespektrogram...';

  @override
  String get spectrogramInstruction =>
      'Om ljudet inte startar automatiskt, vänligen interagera med sidan eller kontrollera dina webbläsarbehörigheter.';

  @override
  String get configureServerFirst =>
      'Konfigurera först serveradressen i Inställningar';

  @override
  String get recentDetections => 'Senaste detekteringar';

  @override
  String get latestDetection => 'Senaste detektering';

  @override
  String get audioFile => 'Ljudfil';

  @override
  String get playing => 'Spelar';

  @override
  String get noDetectionsToday => 'Inga detekteringar idag';

  @override
  String get systemListening => 'Systemet lyssnar...';

  @override
  String get errorOccurred => 'Ett fel uppstod';

  @override
  String get overview => 'Översikt';

  @override
  String get detectionsAllTime => 'Detekteringar\ntotalt';

  @override
  String get detectionsToday => 'Detekteringar\nidag';

  @override
  String get detectionsLastHour => 'Detekteringar\nsenaste timmen';

  @override
  String get speciesToday => 'Arter\nidag';

  @override
  String get speciesAllTime => 'Arter\ntotalt';

  @override
  String get statsLoadingError => 'Fel vid laddning av statistik';

  @override
  String get todaysDetections => 'Dagens detekteringar';

  @override
  String get noDetectionsForSpecies => 'Inga upptäckter för denna art';

  @override
  String get removeFilter => 'Ta bort filtret';

  @override
  String detectionsCount(int count) {
    return '$count upptäckter';
  }

  @override
  String get filterDetections => 'Filtrera detekteringar';

  @override
  String get minimumConfidenceThreshold => 'Minsta konfidensgräns';

  @override
  String get reset => 'Återställ';

  @override
  String get apply => 'Verkställ';

  @override
  String get charts => 'Diagram';

  @override
  String get daily => 'Dagligen';

  @override
  String get weekly => 'Veckovis';

  @override
  String get monthly => 'Månatlig';

  @override
  String get detectionsBySpecies => 'Detektioner efter art';

  @override
  String get hourlyDistribution => 'Timfördelning';

  @override
  String get noChartAvailable => 'Inget diagram tillgängligt';

  @override
  String get weeklyReport => 'Veckorapport';

  @override
  String get monthlyReport => 'Månadsrapport';

  @override
  String get newSpecies => 'Ny art';

  @override
  String get newFemale => 'Ny!';

  @override
  String get identifiedSpecies => 'Identifierade arter';

  @override
  String get byDate => 'Efter datum';

  @override
  String get bySpecies => 'Efter art';

  @override
  String exportToEbird(String date) {
    return 'Exportera till eBird ($date)';
  }

  @override
  String get noRecordings => 'Inga inspelningar';

  @override
  String get deleteRecording => 'Ta bort inspelning';

  @override
  String deleteRecordingConfirmation(String name, String date, String time) {
    return 'Vill du ta bort \"$name\" från $date $time?';
  }

  @override
  String get cancel => 'Avbryt';

  @override
  String get delete => 'Ta bort';

  @override
  String get noSpeciesFound => 'Inga arter hittades.';

  @override
  String get unknown => 'Okänd';

  @override
  String get noRecordingsAvailable => 'Inga inspelningar tillgängliga.';

  @override
  String get play => 'Spela';

  @override
  String get changeId => 'Ändra ID';

  @override
  String get protect => 'Skydda';

  @override
  String get unprotect => 'Ta bort skydd';

  @override
  String get download => 'Ladda ner';

  @override
  String get cannotDownloadFile => 'Kan inte ladda ner fil';

  @override
  String get errorLoading => 'Fel vid laddning';

  @override
  String get autoDetectionsViaBirdNet =>
      'Automatisk upptäckt via BirdNET-Pi...';

  @override
  String get downloadStartedSuccessfully =>
      'Nedladdningen startade framgångsrikt!';

  @override
  String get cannotDownloadCsv => 'Det går inte att ladda ner CSV.';

  @override
  String get zipDownloadInProgress => 'ZIP-nedladdning pågår...';

  @override
  String get cannotOpenZipUrl =>
      'Det går inte att öppna URL för ZIP-nedladdning';

  @override
  String get serverDidNotReturnDownloadUrl =>
      'Servern returnerade inte nedladdningsadressen.';

  @override
  String get unknownError => 'Okänt fel';

  @override
  String get serverError => 'Serverfel';

  @override
  String get ebirdExport => 'eBird-export';

  @override
  String get generateCsvForEbird => 'Generera CSV för eBird';

  @override
  String get downloadAudioZip => 'Generera ljud-ZIP-filer för eBird';

  @override
  String get close => 'Stäng';

  @override
  String get continueStep => 'Fortsätt';

  @override
  String get back => 'Bakåt';

  @override
  String get review => 'Granska';

  @override
  String get configuration => 'Konfiguration';

  @override
  String get summary => 'Sammanfattning';

  @override
  String get autoRemoveLessThan80 => 'Ta bort automatiskt < 80 %';

  @override
  String speciesRead(int totalSpecies, int totalDetects) {
    return 'Art läst: $totalSpecies | Förekomster: $totalDetects';
  }

  @override
  String detectionsCountStr(int count) {
    return '$count upptäckter';
  }

  @override
  String get protocol => 'Protokoll';

  @override
  String get stationaryPoint => 'Stationär - Fast punkt';

  @override
  String get nocturnalFlightCall => 'Nattligt flyktläte (NFC)';

  @override
  String get incidental => 'Tillfällig';

  @override
  String get localityName => 'Platsnamn *';

  @override
  String get requiredField => 'Obligatoriskt fält';

  @override
  String get numberOfObservers => 'Antal observatörer';

  @override
  String get additionalComments => 'Ytterligare kommentarer';

  @override
  String get includeAudioFileNamesInComments =>
      'Inkludera ljudfilnamn i kommentarer';

  @override
  String get readyForExport => 'Klar för export';

  @override
  String get totalUniqueSpecies => 'Totalt antal arter (unik)';

  @override
  String get hourlyModeledChecklists => 'Tidsmodellerade checklistor';

  @override
  String get averageConfidence => 'Genomsnittligt förtroende';

  @override
  String get wizardInfoText =>
      'Genom att trycka på \"Generera CSV\" kommer filen att sammanställas och dela stationerna efter timmar, redo att laddas upp till eBird.';

  @override
  String get statistics => 'Statistik';

  @override
  String get systemLogs => 'Systemloggar';

  @override
  String get systemTools => 'Systemverktyg';

  @override
  String get systemControls => 'Systemkontroller';

  @override
  String get restart => 'Starta om';

  @override
  String get restartRaspberryPi => 'Starta om Raspberry Pi';

  @override
  String get areYouSureYouWantToRestart =>
      'Är du säker på att du vill starta om systemet?';

  @override
  String get update => 'Uppdatera';

  @override
  String get updateBirdNetPi =>
      'Uppdatera BirdNET-Pi till den senaste versionen';

  @override
  String get doYouWantToUpdateBirdNet => 'Vill du uppdatera BirdNET-Pi?';

  @override
  String get shutdown => 'Stäng av';

  @override
  String get shutdownRaspberryPi => 'Stäng av Raspberry Pi';

  @override
  String get areYouSureYouWantToShutdown =>
      'Är du säker på att du vill stänga av systemet?';

  @override
  String get clearAllData => 'Rensa alla data';

  @override
  String get removeAllRecordingsAndDetections =>
      'Ta bort alla inspelningar och upptäckter';

  @override
  String get warningAllDataWillBeDeleted =>
      'VARNING: All data kommer att raderas permanent. Fortsätta?';

  @override
  String get services => 'Tjänster';

  @override
  String get liveAudioStream => 'Live ljudström';

  @override
  String get birdNetAnalysis => 'BirdNET-analys';

  @override
  String get birdNetRecording => 'BirdNET-inspelning';

  @override
  String get birdNetLog => 'BirdNET-logg';

  @override
  String get chartViewer => 'Diagramvisare';

  @override
  String get spectrogram => 'Spektrogram';

  @override
  String get quickActions => 'Snabbåtgärder';

  @override
  String get stopServices => 'Stoppa tjänster';

  @override
  String get restartServices => 'Starta om tjänster';

  @override
  String get confirm => 'Bekräfta';

  @override
  String get execution => 'Utförande:';

  @override
  String get commandExecuted => '✅ Kommando utfört';

  @override
  String errorMsg(String error) {
    return '❌ Fel: $error';
  }

  @override
  String errorMsgSimple(String error) {
    return 'Fel $error';
  }

  @override
  String get settings => 'Inställningar';

  @override
  String get basicSettings => 'Grundinställningar';

  @override
  String get basicSettingsSubtitle =>
      'Konfigurera tid, plats, språk och aviseringar.';

  @override
  String get advancedSettings => 'Avancerade inställningar';

  @override
  String get advancedSettingsSubtitle =>
      'Konfigurera ljud, sekretess, diskhantering och mer.';

  @override
  String get connection => 'Anslutning';

  @override
  String get birdNetPiServerAddress => 'BirdNET-Pi-serveradress';

  @override
  String get enterIpOrHostname =>
      'Ange IP-adressen eller värdnamnet för din Raspberry Pi';

  @override
  String get testInProgress => 'Test pågår...';

  @override
  String get saveAndTestConnection => 'Spara och testa anslutningen';

  @override
  String get deviceInformation => 'Enhetsinformation';

  @override
  String get loading => 'Laddar...';

  @override
  String get notConnected => 'Ej ansluten';

  @override
  String get configureServerAddress => 'Konfigurera serveradressen';

  @override
  String get latitude => 'Latitud';

  @override
  String get longitude => 'Longitud';

  @override
  String get locality => 'Ort';

  @override
  String get stateProvince => 'stat/provins';

  @override
  String get countryCode => 'Landskod';

  @override
  String get information => 'Information';

  @override
  String get appVersion => 'Version 1.0.0';

  @override
  String get appDescription =>
      'Companion app för BirdNET-Pi. Övervaka fågeldetekteringar från din Raspberry Pi.';

  @override
  String connectedTo(String url) {
    return '✅ Ansluten till $url';
  }

  @override
  String cannotConnectTo(String url) {
    return '❌ Kan inte ansluta till $url';
  }

  @override
  String errorLoadingSettings(String error) {
    return 'Fel vid laddning av inställningar: $error';
  }

  @override
  String get basicSettingsSavedSuccessfully => 'Grundinställningar sparade';

  @override
  String get errorWhileSaving => 'Fel när du sparade';

  @override
  String exceptionDuringSave(String error) {
    return 'Undantag vid lagring: $error';
  }

  @override
  String get model => 'Modell';

  @override
  String get selectAModel => 'Välj en modell:';

  @override
  String get speciesRangeModel => 'Artserie modell V2.4 - V2';

  @override
  String get speciesOccurrenceFrequencyThreshold =>
      'Arters förekomstfrekvens Tröskelvärde [0,0005, 0,99]:';

  @override
  String get location => 'Plats';

  @override
  String get siteName => 'Platsnamn:';

  @override
  String get latitudeInput => 'Latitud:';

  @override
  String get longitudeInput => 'Longitud:';

  @override
  String get birdWeatherToken => 'BirdWeather Token:';

  @override
  String get notificationsApprise => 'Aviseringar (Apprise)';

  @override
  String get appriseConfig => 'Konfiguration av Apprise Notifications:';

  @override
  String get notificationTitle => 'Aviseringstext:';

  @override
  String get notificationBody => 'Aviseringsrutan:';

  @override
  String get notifyNewInfrequent => 'Meddela varje ny sällsynt art upptäckt';

  @override
  String get notifyFirstDetectionOfDay =>
      'Meddela varje art första upptäckt för dagen';

  @override
  String get notifyEachNewDetection => 'Avisera varje ny detektering';

  @override
  String get sendWeeklyReport => 'Skicka veckorapport';

  @override
  String get minTimeBetweenNotifications =>
      'Minsta tid mellan anmälningar av samma art (sek):';

  @override
  String get excludeTheseSpecies => 'Uteslut dessa arter (kommaseparerade):';

  @override
  String get onlyNotifyForTheseSpecies =>
      'Meddela ENDAST för dessa arter (kommaseparerad):';

  @override
  String get imageSource => 'Bildkälla';

  @override
  String get imageProvider => 'Bildleverantör:';

  @override
  String get flickrApiKey => 'Flickr API-nyckel:';

  @override
  String get flickrFilterEmail =>
      'Sök bara efter foton från denna Flickr-användare:';

  @override
  String get localization => 'Lokalisering';

  @override
  String get databaseLanguage => 'Databasspråk:';

  @override
  String get otherInfo => 'Övrig info';

  @override
  String get infoSite => 'Infosajt:';

  @override
  String get themeWeb => 'Grafiskt tema (Webb)';

  @override
  String get themeLight => 'Ljus';

  @override
  String get themeDark => 'Mörk';

  @override
  String get colorScheme => 'Färgschema:';

  @override
  String get sfThreshHelp =>
      'Detta värde används av modellen för att begränsa listan över möjliga arter som den kommer att försöka detektera, givet den lägsta förekomstfrekvensen. Ett tröskelvärde på 0,03 betyder att för att en art ska inkluderas i denna lista måste den i genomsnitt synas på minst 3 % av historiskt inlämnade eBird-checklistor för din givna lat/lon/aktuella vecka på året. Så ju lägre tröskeln är, desto sällsynta arter kommer den att inkludera.';

  @override
  String get birdWeatherHelp =>
      'BirdWeather är en väderkarta för fågelljud. Stationer runt om i världen levererar ljud- och videoströmmar till BirdWeather där de sedan analyseras av BirdNET och jämförs med eBird Grid-data. OBS: Genom att använda din BirdWeather-token samtycker du till att dela dina ljudlandskap och upptäckter med BirdWeather.';

  @override
  String get flickrHelp =>
      'Ställ in din Flickr API-nyckel för att aktivera visning av fågelbilder bredvid upptäckter. \"Sök endast efter foton från den här Flickr-användaren\" tillåter filtrering efter ett specifikt konto-e-post.';

  @override
  String get databaseLangHelp =>
      'Ändra detta endast vid första installationen!';

  @override
  String get infoSiteHelp =>
      'Välj var du vill hämta ytterligare artinformation. allaboutbirds.org är standard; ebird.org har fler europeiska arter.';

  @override
  String get none => 'Ingen';

  @override
  String get advancedSettingsSavedSuccessfully =>
      'Avancerade inställningar sparade';

  @override
  String get privacyRecordings => 'Sekretess för inspelningar';

  @override
  String get privacyThreshold => 'Sekretessgräns [0, 99]:';

  @override
  String get diskSpaceManagement => 'Hantering av diskutrymme';

  @override
  String get whenDiskIsFull => 'När disken är full:';

  @override
  String get purgeCapacity => 'Rensningskapacitet [% tröskel]:';

  @override
  String get maxFilesToKeepPerSpecies =>
      'Max filer att behålla per art (0 = inaktivera):';

  @override
  String get audioSettings => 'Ljudinställningar';

  @override
  String get alsaInputCaptureDevice => 'ALSA-inmatningsenhet (ljudkort):';

  @override
  String get numberOfAudioChannels => 'Antal ljudkanaler att extrahera från:';

  @override
  String get overlap => 'Överlappning (sek) [0, 2.9]:';

  @override
  String get audioFormat => 'Ljudformat:';

  @override
  String get recordingLength => 'Inspelningstid (sek):';

  @override
  String get extractionLength => 'Extraktionstid (sek):';

  @override
  String get rtspAudioSharing => 'RTSP-ljuddelning';

  @override
  String get shareLiveAudioStream =>
      'URL för RTSP-ström (lämna tomt för att inaktivera)';

  @override
  String get playAudioStreamThroughWebUi =>
      'Spela ljudström via webbgränssnittet?';

  @override
  String get caddyPassword => 'Caddy-lösenord';

  @override
  String get appPassword => 'App-lösenord:';

  @override
  String get customLogoImage => 'Anpassad logotyp';

  @override
  String get customImageUrl => 'Anpassad bildadress:';

  @override
  String get customImageTitle => 'Anpassad bildtitel:';

  @override
  String get birdNetLiteModelSettings => 'BirdNET-Lite modellinställningar';

  @override
  String get confidenceThreshold => 'Konfidensgräns [0, 0,99]:';

  @override
  String get sensitivity => 'Känslighet [0,5, 1,5]:';

  @override
  String get otherSettings => 'Andra inställningar';

  @override
  String get silenceUpdateIndicator =>
      'Tysta \"Uppdatering tillgänglig\"-indikator';

  @override
  String get automaticUpdate => 'Automatisk uppdatering';

  @override
  String get saveRawSpectrograms => 'Spara råspektrogram';

  @override
  String get generateLdfcsStandard => 'LDFCS (Standard termisk)';

  @override
  String get generateLdfcsIndices => 'LDFCS (Akustiska index)';

  @override
  String get loggingLevels => 'Loggnivåer';

  @override
  String get birdnetRecordingService => 'BirdNET Recording Service:';

  @override
  String get spectrogramViewerService => 'Spectrogram Viewer Service:';

  @override
  String get liveAudioStreamService => 'Live Audio Stream Service:';

  @override
  String get speciesListsManagement => 'Hantering av artlistor';

  @override
  String get inclusion => 'Inkludering';

  @override
  String get exclusion => 'Exkludering';

  @override
  String get whitelist => 'Vitlista';

  @override
  String get speciesAlreadyInList => 'Arten finns redan i listan';

  @override
  String get listSavedSuccessfully => 'Listan sparad';

  @override
  String get errorSavingList => 'Fel när listan skulle sparas';

  @override
  String errorLoadingList(String error) {
    return 'Det gick inte att läsa in listan:\\n$error';
  }

  @override
  String get retry => 'Försök igen';

  @override
  String get searchSpeciesHint =>
      'Sök efter arter (t.ex. Turdus merula_Common Blackbird)';

  @override
  String get loadingSpecies => 'Laddar arter...';

  @override
  String get errorLoadingSpecies => 'Det gick inte att läsa in arter';

  @override
  String get noSpeciesInThisList => 'Inga arter i listan.';

  @override
  String get removeFromList => 'Ta bort från listan';

  @override
  String get saving => 'Sparar...';

  @override
  String get save => 'Spara';

  @override
  String get loginRequired => 'Inloggning krävs';

  @override
  String get loginTitle => 'Autentisering';

  @override
  String get loginSubtitle =>
      'Ange dina referenser för att komma åt skyddade funktioner.';

  @override
  String get username => 'Användarnamn';

  @override
  String get password => 'Lösenord';

  @override
  String get loginEmptyError => 'Ange användarnamn och lösenord';

  @override
  String get loginInvalidError => 'Ogiltiga användaruppgifter';

  @override
  String get authenticated => 'Autentiserad';

  @override
  String get signIn => 'Logga in';

  @override
  String get loggedInMessage => 'Du är för närvarande autentiserad.';

  @override
  String get logout => 'Logga ut';

  @override
  String get login => 'Logga in';

  @override
  String get audioStream => 'Ljudström';

  @override
  String get pressPlayToListen => 'Tryck på spela för att lyssna';

  @override
  String get loginToStart => 'Logga in med 🔒 för att börja';

  @override
  String get streamRequiresAuth =>
      'Streamen kräver autentisering. Tryck på ikonen 🔒 uppe till höger för att logga in.';

  @override
  String get liveAudioFootnote => 'BirdNET-Pi Live Audio';

  @override
  String get unmute => 'Slå på ljudet';

  @override
  String get mute => 'Ljud av';

  @override
  String get resume => 'Återuppta';

  @override
  String get pause => 'Pausa';

  @override
  String get autoRefresh => 'Automatisk uppdatering';

  @override
  String get pressPlaySpectrogram => 'Tryck på ▶ för att visa spektrogrammet';

  @override
  String get pressPlayRealtimeSpectrogram =>
      'Tryck på ▶ för att starta realtidsspektrogrammet';

  @override
  String get loginThenPlay => 'Logga in med 🔒 tryck sedan på ▶';

  @override
  String get currentAnalyzing => 'Analyserar nu';

  @override
  String get accessRestricted => 'Åtkomst begränsad';

  @override
  String get loginToAccessSection => 'Logga in för att komma åt denna sektion.';

  @override
  String get iframeNotSupported => 'Iframes stöds strikt på webbversionen.';

  @override
  String get error => 'Fel';

  @override
  String get otherUtilities => 'Övriga verktyg';

  @override
  String liveSeconds(int seconds) {
    return 'LIVE · ${seconds}s';
  }

  @override
  String get spectrogramNotAvailable => 'Spektrogram ej tillgängligt';

  @override
  String get ebirdCountIdentifier => 'Nr';

  @override
  String get ebirdCountDefault => 'X';

  @override
  String get ebirdProtocolStationary => 'Stationär';

  @override
  String get ebirdProtocolIncidental => 'Tillfällig';

  @override
  String get ebirdProtocolNFC => 'P54';

  @override
  String get tooltipRefresh => 'Uppdatera';

  @override
  String get tooltipStop => 'Stoppa';

  @override
  String get tooltipStart => 'Starta';

  @override
  String get tooltipRestart => 'Starta om';

  @override
  String get systemInfo => 'Systeminfo';

  @override
  String get fileManager => 'Filhanterare';

  @override
  String get databaseMaintenance => 'Databasunderhåll';

  @override
  String get webTerminal => 'Webbterminal';

  @override
  String get tooltipOpenMenu => 'Öppna meny';

  @override
  String get tooltipRefreshData => 'Uppdatera data';

  @override
  String get tooltipPreviousDay => 'Föregående dag';

  @override
  String get tooltipNextDay => 'Nästa dag';

  @override
  String get tooltipPreviousWeek => 'Föregående vecka';

  @override
  String get tooltipNextWeek => 'Nästa vecka';

  @override
  String get tooltipDeleteRecording => 'Radera inspelning';

  @override
  String get tooltipClearSearch => 'Rensa sökning';

  @override
  String get tooltipCloseSearch => 'Stäng sökning';

  @override
  String get tooltipSearch => 'Sök';

  @override
  String get tooltipPlay => 'Spela ljud';

  @override
  String get tooltipPickDate => 'Välj datum';

  @override
  String get passwordOptionalHint => 'Lämna tomt om inte inställt';

  @override
  String get systemStatus => 'Systemstatus';

  @override
  String get sysInfoUptime => 'Drifttid';

  @override
  String get sysInfoDisk => 'Disk';

  @override
  String get sysInfoMemory => 'Minne';

  @override
  String get sysInfoCpuTemp => 'CPU-temp';

  @override
  String get sysInfoBranch => 'Gren';

  @override
  String sysInfoCommitsBehind(int count) {
    return '$count begår bakom';
  }

  @override
  String get sysInfoLoadingError =>
      'Det gick inte att läsa in systeminformation.';

  @override
  String get enable => 'Aktivera';

  @override
  String get disable => 'Inaktivera';

  @override
  String weekStr(int weekNumber, int year) {
    return 'Vecka $weekNumber - $year';
  }

  @override
  String get groupBySpecies => 'Grupp efter art';

  @override
  String get groupByTime => 'Gruppera efter tid';

  @override
  String get readOnWikipedia => 'Läs på Wikipedia';

  @override
  String get loadingWikipedia => 'Laddar information från Wikipedia...';

  @override
  String get noWikipediaInfo =>
      'Ingen information hittades på Wikipedia för denna art.';

  @override
  String get searchSpecies => 'Sök arter...';

  @override
  String get noResultsFound => 'Inga resultat hittades';

  @override
  String get noSpeciesDetected => 'Inga arter detekterade';

  @override
  String get species => 'Arter';

  @override
  String get detections => 'Detekteringar';

  @override
  String get maxConfidence => 'Högsta konfidens';

  @override
  String get topSpecies => 'Topp arter';

  @override
  String get fromDate => 'Från datum';

  @override
  String get toDate => 'Till datum';

  @override
  String get fromTime => 'Från tid';

  @override
  String get toTime => 'Till tid';

  @override
  String get byPeriod => 'Efter period';

  @override
  String get selectSpecies => 'Välj arter';

  @override
  String get allSpecies => 'Alla arter';

  @override
  String get search => 'Söka';

  @override
  String occurrenceCount(int count) {
    return 'n. $count';
  }

  @override
  String get firstSeen => 'Först sedd';

  @override
  String get lastSeen => 'Senast sedd';

  @override
  String get firstSeenPeriod => 'Första gången (period)';

  @override
  String get lastSeenPeriod => 'Senast sett (period)';

  @override
  String get thirtyDaysTrend => '30 dagars trend';

  @override
  String get avgConfidence => 'Genomsn. konfidens';

  @override
  String get mySpecies => 'Mina Arter';

  @override
  String get bestDetection => 'Bästa Detektion';

  @override
  String get externalInfoLink => 'Extern Info';

  @override
  String get includedListInfo =>
      'Varning! Om den här listan innehåller NÅGRA arter, kommer systemet BARA att känna igen de arterna. Håll denna lista TOM om du inte är BARA intresserad av att upptäcka specifika arter.';

  @override
  String get excludedListInfo =>
      'När önskad art är markerad klickar du på den och klickar sedan på LÄGG TILL för att utesluta den.';

  @override
  String get whitelistInfo =>
      'När önskad art är markerad klickar du på den och klickar sedan på LÄGG TILL för att vitlista den. Denna art kommer att upptäckas även om den är under gränsvärdet (Species Occurrence Frequency Threshold) i inställningarna. Detta rekommenderas inte: det är oftast bäst att först pröva båda modellerna av typ occurrence (v1 och v2.4).';

  @override
  String get overnightRange => 'Nattintervall (passerar midnatt)';

  @override
  String get resetFilters => 'Återställ filter';

  @override
  String invalidValueRange(num min, num max) {
    return 'Värdet måste vara mellan $min og $max';
  }

  @override
  String get speciesListTester => 'Artlista Tester';

  @override
  String get previewSpeciesList => 'Förhandsgranska artlista';

  @override
  String get threshold => 'Tröskel:';

  @override
  String get sfThreshHelpExtended =>
      'Detta värde används av modellen för att begränsa listan över möjliga arter som den kommer att försöka detektera, givet den lägsta förekomstfrekvensen. Ett tröskelvärde på 0,03 betyder att för att en art ska inkluderas i denna lista måste den i genomsnitt synas på minst 3 % av historiskt inlämnade eBird-checklistor för din givna lat/lon/aktuella vecka på året. Så ju lägre tröskeln är, desto sällsynta arter kommer den att inkludera.\n\n[Ingående teknisk beskrivning här](https://github.com/kahst/BirdNET-Analyzer/discussions/234)';

  @override
  String get sfThreshTesterHint =>
      'Om du vill experimentera med detta tröskelvärde...';

  @override
  String get sfThreshTesterLegacyHint =>
      'Klicka på \"Uppdatera inställningar\" längst ner på den här sidan för att installera lämplig etikettfil, kom sedan tillbaka hit så kan du använda artlisttestaren.';

  @override
  String get appriseConfigHelp =>
      'Apprise Notifications kan ställas in och aktiveras för 90+ aviseringstjänster. Varje tjänst bör vara på sin egen linje.\n\n**Exempel:**\n- `mailto://<användare>:<lösenord>@gmail.com`\n- `tgram://<bot_token>/<chat_id>`\n- `discord://<WebhookID>/<WebhookToken>`\n\n[Fullständig Apprise Wiki](https://github.com/caronc/apprise/wiki)';

  @override
  String get notificationVarsHelp =>
      'Du kan använda följande variabler i din titel och text:\n\n- `\$sciname`: Vetenskapligt namn\n- `\$comname`: Vanligt namn\n- `\$confidencepct`: Förtroendepoäng i procent\n- `\$listenurl`: Länk till upptäckten\n- `\$date`, `\$time`, `\$week`: Datum/Tid-information\n- `\$image`: Artbild\n- `\$reason`: Anledning till meddelande';

  @override
  String get excludeSpeciesHelp => 'Exkludera dessa arter från aviseringar.';

  @override
  String get includeSpeciesHelp =>
      'Meddela ENDAST för dessa arter (kommaseparerade namn).';

  @override
  String get serverUrl => 'Server-URL';

  @override
  String get pleaseEnterUrl => 'Ange en server-URL';

  @override
  String get serverUnreachable => 'Servern kan inte nås.';

  @override
  String get welcomeToBirdNetPi => 'Välkommen till BirdNET-Pi';

  @override
  String get enterServerUrlDescription =>
      'För att komma igång, ange URL:en till din BirdNET-Pi-server.';

  @override
  String get connect => 'Anslut';

  @override
  String get serverUpdatedSuccessfully => 'Servern har uppdaterats!';

  @override
  String get serverInformation => 'Serverinformation';

  @override
  String get success => 'Klart';

  @override
  String get noData => 'Inga data';

  @override
  String get trends => 'Trender';

  @override
  String get selectSpeciesToViewTrends => 'Välj en art för att se trender';

  @override
  String speciesDetailsError(String error) {
    return 'Artinformationsfel: $error';
  }

  @override
  String get fromLabel => 'Från';

  @override
  String get toLabel => 'Till';

  @override
  String get exportMenuLabel => 'Exportera';

  @override
  String get exportDataTitle => 'Exportera data';

  @override
  String get ebirdExportDesc => 'Guidat flöde för att lämna in checklistor.';

  @override
  String get csvExport => 'Exportera till CSV';

  @override
  String get csvExportDesc => 'Rådata filtrerad efter datum och art.';

  @override
  String get audioZipExport => 'Daglig ljudexport';

  @override
  String get audioZipExportDesc => 'Begär en zip för alla inspelningar.';

  @override
  String get zipManager => 'ZIP-hantering';

  @override
  String get zipManagerDesc => 'Ladda ner eller ta bort zip-filer på servern.';

  @override
  String get startDate => 'Startdatum';

  @override
  String get endDate => 'Slutdatum';

  @override
  String get filterBySpeciesOptional => 'Filtrera efter art (valfritt)';

  @override
  String get selectedSpecies => 'Utvalda arter';

  @override
  String get emptyIncludeAllSpecies => '* Om tom: inkluderar alla arter';

  @override
  String get executeExport => 'UTFÖR EXPORT';

  @override
  String get chooseFullDayText =>
      'Välj dagen för vilken du vill exportera inspelningar:';

  @override
  String get requestZipGeneration => 'BEGÄRAN ZIP GENERATION';

  @override
  String get zipGenerationWarning =>
      '* Operationen kan ta minuter. Du kan ladda ner zip-filen från avsnittet \"Zip Management\".';

  @override
  String get zipGenerationStarted =>
      'ZIP-generering har startat. Den kommer att finnas i avsnittet Zip Hanterare.';

  @override
  String get refreshList => 'Uppdatera listan';

  @override
  String get downloadZip => 'Ladda ner';

  @override
  String get filterSpecies => 'Filter arter';

  @override
  String get allSpeciesWillBeExported => 'Alla arter kommer att exporteras.';

  @override
  String get export => 'Exportera';

  @override
  String get hourlyDistributionDetections =>
      'Fördelning per timme (detekteringar)';

  @override
  String get dayNightWeatherProfile => 'Profil för dag/natt (väder)';

  @override
  String get dailyDetections => 'Dagliga detekteringar';

  @override
  String get temperatureUnitLabel => 'Temperatur (°C)';

  @override
  String get windSpeedUnitLabel => 'Vindhastighet (km/h)';

  @override
  String get densityMapSunInfo =>
      'Densittetskarta med soluppgång och solnedgång';

  @override
  String get externalSheet => 'Externt ark';

  @override
  String get totalAllTime => 'Totalt (alltid)';

  @override
  String get detectionsLabel => 'Detekteringar';

  @override
  String get maxConfidenceLabel => 'Högsta konfidens';

  @override
  String get averageConfidenceLabel => 'Genomsnittlig konfidens';

  @override
  String get dayLegend => 'Dag ☀️';

  @override
  String get nightLegend => 'Natt 🌙';

  @override
  String get weatherClear => 'Klart';

  @override
  String get weatherCloudy => 'Molnigt';

  @override
  String get weatherFog => 'Dimma';

  @override
  String get weatherRain => 'Regn';

  @override
  String get weatherSnow => 'Snö';

  @override
  String get weatherThunderstorm => 'Åska';

  @override
  String get loadingAudioLabel => 'Laddar ljud...';

  @override
  String get errorLoadingAudioLabel => 'Fel vid laddning av ljud';

  @override
  String get detectionsTotal => 'Detekteringar';

  @override
  String get ebirdExportError => 'Fel vid begäran om ZIP-generering.';

  @override
  String get temperature => 'Temperatur';

  @override
  String get wind => 'Vind';

  @override
  String get dateLabel => 'Datum';

  @override
  String get notAvailable => 'Inte tillgänglig';

  @override
  String get ldfcsStandardTitle => 'Långtids-spektrogram (Standard)';

  @override
  String get ldfcsIndicesTitle => 'Långtids-spektrogram (Akustiska index)';

  @override
  String get ldfcsDescription => '24-timmars inspelningsvisualisierung';

  @override
  String get weeklyLdfcsStandard => 'Veckovis LDFCS (Standard)';

  @override
  String get weeklyLdfcsIndices => 'Veckovis LDFCS (Akustiska index)';

  @override
  String get monthlyLdfcsStandard => 'Månatlig LDFCS (Standard)';

  @override
  String get monthlyLdfcsIndices => 'Månatlig LDFCS (Akustiska index)';

  @override
  String get dailyInsightsTitle => 'Dagliga insikter';

  @override
  String get weeklyInsightsTitle => 'Veckovisa insikter';

  @override
  String get monthlyInsightsTitle => 'Månatliga insikter';

  @override
  String get hourlyActivityTitle => 'Timvis aktivitet';

  @override
  String get speciesDiversityTitle => 'Arternas mångfald';

  @override
  String get others => 'Övriga';

  @override
  String get detShort => 'DET';

  @override
  String get backupRestore => 'Säkerhetskopiering och återställning';

  @override
  String get backupRestoreSubtitle =>
      'Hantera säkerhetskopior av databas och inspelningar.';

  @override
  String get backup => 'Säkerhetskopiering';

  @override
  String get restore => 'Återställning';

  @override
  String get createBackup => 'Skapa ny säkerhetskopia';

  @override
  String get generatingBackup => 'Genererar säkerhetskopia...';

  @override
  String get availableBackups => 'Tillgängliga säkerhetskopior';

  @override
  String get noBackupsAvailable => 'Inga säkerhetskopior tillgängliga';

  @override
  String get backupCompleted => 'Slutfört';

  @override
  String get downloadBackup => 'Ladda ner säkerhetskopia';

  @override
  String get restoreBackup => 'Återställ säkerhetskopia';

  @override
  String backupSize(String size) {
    return 'Beräknad storlek på säkerhetskopia: $size';
  }

  @override
  String get backupWarning =>
      'Varning: Generering av säkerhetskopian kan ta flera minuter.';

  @override
  String get restoreWarning =>
      'Varning: Återställning kommer att skriva över nuvarande data och starta om tjänster.';

  @override
  String get selectBackupFile => 'Välj säkerhetskopia (.tar)';

  @override
  String get restoreStarted =>
      'Återställning startad. Systemet startar snart om.';

  @override
  String get errorRestoring => 'Fel vid återställning.';

  @override
  String get restoreFtpInstructions =>
      'Obs: För stora säkerhetskopior rekommenderas det att ladda upp arkivet manuellt via FTP/SFTP till katalogen /home/[user]/BirdSongs/Restore/restore.tar innan du klickar på start.';

  @override
  String get uploadCancel => 'Avbryt uppladdning';

  @override
  String ldfcsImagesAvailable(int count) {
    return '$count bilder tillgängliga';
  }

  @override
  String get chartDataNotAvailable => 'Diagramdata ej tillgänglig';

  @override
  String errorDeletingBackup(String error) {
    return 'Fel vid borttagning: $error';
  }

  @override
  String get confirmDeleteBackup =>
      'Är du säker på at du vill ta bort denna säkerhetskopia?';

  @override
  String get selectValidTarFile => 'Vänligen välj en giltig .tar-fil';

  @override
  String get uploadCancelled => 'Uppladdning avbruten';

  @override
  String errorUploadingBackup(String error) {
    return 'Fel vid uppladdning: $error';
  }

  @override
  String get validationContent => 'Valideringsinnehåll';

  @override
  String get startRestore => 'STARTA ÅTERSTÄLLNING';

  @override
  String get fullscreenTooltip => 'Helskärm';

  @override
  String get deleteArchiveTooltip => 'Ta bort arkiv';

  @override
  String get gain => 'Förstärkning';

  @override
  String get delayLabel => 'Fördröjning';

  @override
  String get downloadError => 'Nedladdningsfel';

  @override
  String get startingRestore => 'Startar återställning...';

  @override
  String get geomodelV3Info =>
      'Använder BirdNET+ Geomodel V3.0 för artfiltrering efter plats och vecka';

  @override
  String get v3ExtraClassesTitle => 'Ytterligare klasser (BirdNET+ V3.0)';

  @override
  String get v3ExtraClassesSubtitle =>
      'Fåglar (Aves) är alltid aktiverade. Välj eventuella ytterligare ljudklasser att identifiera:';

  @override
  String get taxonAmphibia => 'Groddjur';

  @override
  String get taxonInsecta => 'Insekter';

  @override
  String get taxonMammalia => 'Däggdjur';

  @override
  String get taxonReptilia => 'Kräldjur';

  @override
  String get taxonActinopterygii => 'Fiskar';

  @override
  String get taxonArachnida => 'Spindeldjur';

  @override
  String get taxonAnthropogenic => 'Antropogena ljud';

  @override
  String get taxonGeophony => 'Geofoni (Eld)';

  @override
  String get taxonMusic => 'Musik';

  @override
  String get v3ChunkDuration => 'Segmentlängd (sekunder)';

  @override
  String get v3ChunkDurationHelp =>
      'Längd på ljudfönstret som analyseras av BirdNET+ V3.0. 3s ger högre tidsupplösning; 5s minskar CPU-användningen med ~40 % på 15s-inspelningar (färre segment per fil).';

  @override
  String get v3Threads => 'CPU-trådar';

  @override
  String get v3ThreadsHelp =>
      'Antal CPU-trådar som används av TFLite-tolken för BirdNET+ V3.0. På Raspberry Pi 4 ger 2 trådar (eller 1 för minimal värme/belastning) bäst effektivitet utan att mätta alla 4 kärnor.';

  @override
  String get wpVocalizationEnabled =>
      'WP-lätetaggning (Sång / Flyktläte / Läte)';

  @override
  String get wpVocalizationEnabledSubtitle =>
      'Använder den västpalearktiska ONNX-modellen på BirdNET+ V3.0-embeddings för att märka detektioner som Sång, Flyktläte eller Läte utan att ändra arttotalerna.';

  @override
  String get wpVocMinConf => 'Min. konfidens för läte [0.35 - 0.95]';

  @override
  String get wpVocMinConfHelp =>
      'Minsta sannolikhet som krävs för att tilldela en lätetagg (Sång, Flyktläte, Läte). Under denna gräns sparas detektionen utan tagg (rekommenderat: 0.65).';

  @override
  String get vocalizationSong => 'Sång';

  @override
  String get vocalizationFlightCall => 'Flyktläte';

  @override
  String get vocalizationCall => 'Läte';

  @override
  String get vocalizationAll => 'Alla';

  @override
  String get vocalizationUnclassified => 'Oklassificerade';

  @override
  String get vocalizationsInPeriod => 'Läten under perioden';

  @override
  String get timelineTotal => 'Totalt';

  @override
  String get timelineByVocalization => 'Per lätestyp';

  @override
  String get geoFilterEnabled => 'Geografiskt och säsongsfilter (Geomodel)';

  @override
  String get geoFilterEnabledSubtitle =>
      'Filtrerar detektioner efter dina koordinater och veckonummer. Stäng av för att hoppa över geomodellen men behålla riktiga koordinater för väder, soluppgång/solnedgång och export.';
}
