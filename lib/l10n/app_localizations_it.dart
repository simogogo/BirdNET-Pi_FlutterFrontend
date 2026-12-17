// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'BirdNET-Pi';

  @override
  String get birdMonitoring => 'Monitoraggio Uccelli';

  @override
  String get home => 'Home';

  @override
  String get today => 'Oggi';

  @override
  String get recordings => 'Registrazioni';

  @override
  String get liveStream => 'Live stream';

  @override
  String get liveSpectrogram => 'Spettrogramma Live';

  @override
  String get speciesManagement => 'GESTIONE SPECIE';

  @override
  String get inclusionList => 'Lista Inclusione';

  @override
  String get exclusionList => 'Lista Esclusione';

  @override
  String get analysisLog => 'Log Analisi';

  @override
  String get openWebInterface => 'Apri Interfaccia Web';

  @override
  String get loadingLiveSpectrogram => 'Caricamento Spettrogramma Live...';

  @override
  String get spectrogramInstruction =>
      'Se l\'audio non parte automaticamente, interagisci con la pagina\noppure verifica le autorizzazioni del browser.';

  @override
  String get configureServerFirst =>
      'Configura prima l\'indirizzo del server nelle impostazioni';

  @override
  String get recentDetections => 'Rilevamenti Recenti';

  @override
  String get latestDetection => 'Ultimo Rilevamento';

  @override
  String get audioFile => 'File Audio';

  @override
  String get playing => 'Riproduzione';

  @override
  String get noDetectionsToday => 'Nessun rilevamento oggi';

  @override
  String get systemListening => 'Il sistema sta ascoltando...';

  @override
  String get errorOccurred => 'Si è verificato un errore';

  @override
  String get overview => 'Panoramica';

  @override
  String get detectionsAllTime => 'Rilevamenti\nda sempre';

  @override
  String get detectionsToday => 'Rilevamenti\noggi';

  @override
  String get detectionsLastHour => 'Rilevamenti\nultima ora';

  @override
  String get speciesToday => 'Specie\nindividuate oggi';

  @override
  String get speciesAllTime => 'Specie\nda sempre';

  @override
  String get statsLoadingError => 'Errore caricamento statistiche';

  @override
  String get todaysDetections => 'Rilevamenti di Oggi';

  @override
  String get noDetectionsForSpecies => 'Nessun rilevamento per questa specie';

  @override
  String get removeFilter => 'Rimuovi filtro';

  @override
  String detectionsCount(int count) {
    return '$count rilevamenti';
  }

  @override
  String get filterDetections => 'Filtra Rilevamenti';

  @override
  String get minimumConfidenceThreshold => 'Soglia Confidenza Minima';

  @override
  String get reset => 'Resetta';

  @override
  String get apply => 'Applica';

  @override
  String get charts => 'Grafici';

  @override
  String get daily => 'Giornaliero';

  @override
  String get weekly => 'Settimanale';

  @override
  String get monthly => 'Mensile';

  @override
  String get detectionsBySpecies => 'Rilevamenti per Specie';

  @override
  String get hourlyDistribution => 'Distribuzione Oraria';

  @override
  String get noChartAvailable => 'Nessun grafico disponibile';

  @override
  String get weeklyReport => 'Report Settimanale';

  @override
  String get monthlyReport => 'Report Mensile';

  @override
  String get newSpecies => 'Nuove Specie';

  @override
  String get newFemale => 'Nuova!';

  @override
  String get identifiedSpecies => 'Specie Identificate';

  @override
  String get byDate => 'Per Data';

  @override
  String get bySpecies => 'Per Specie';

  @override
  String exportToEbird(String date) {
    return 'Esporta su eBird ($date)';
  }

  @override
  String get noRecordings => 'Nessuna registrazione';

  @override
  String get deleteRecording => 'Elimina Registrazione';

  @override
  String deleteRecordingConfirmation(String name, String date, String time) {
    return 'Vuoi eliminare \"$name\" del $date $time?';
  }

  @override
  String get cancel => 'Annulla';

  @override
  String get delete => 'Elimina';

  @override
  String get noSpeciesFound => 'Nessuna specie trovata.';

  @override
  String get unknown => 'Sconosciuto';

  @override
  String get noRecordingsAvailable => 'Nessuna registrazione disponibile.';

  @override
  String get play => 'Riproduci';

  @override
  String get changeId => 'Cambia ID';

  @override
  String get protect => 'Proteggi';

  @override
  String get unprotect => 'Rimuovi protezione';

  @override
  String get download => 'Scarica';

  @override
  String get cannotDownloadFile => 'Impossibile scaricare il file';

  @override
  String get errorLoading => 'Errore caricamento';

  @override
  String get autoDetectionsViaBirdNet =>
      'Detection automatiche tramite BirdNET-Pi...';

  @override
  String get downloadStartedSuccessfully => 'Download avviato con successo!';

  @override
  String get cannotDownloadCsv => 'Impossibile scaricare il CSV.';

  @override
  String get zipDownloadInProgress => 'Download ZIP in corso...';

  @override
  String get cannotOpenZipUrl =>
      'Impossibile aprire l\'URL per il download dello ZIP';

  @override
  String get serverDidNotReturnDownloadUrl =>
      'Il server non ha restituito l\'URL di download.';

  @override
  String get unknownError => 'Errore sconosciuto';

  @override
  String get serverError => 'Errore Server';

  @override
  String get ebirdExport => 'Esporta su eBird';

  @override
  String get generateCsvForEbird => 'Genera CSV per eBird';

  @override
  String get downloadAudioZip => 'Genera ZIP file audio per eBird';

  @override
  String get close => 'Chiudi';

  @override
  String get continueStep => 'Continua';

  @override
  String get back => 'Indietro';

  @override
  String get review => 'Revisione';

  @override
  String get configuration => 'Configurazione';

  @override
  String get summary => 'Riepilogo';

  @override
  String get autoRemoveLessThan80 => 'Rimuovi automaticamente < 80%';

  @override
  String speciesRead(int totalSpecies, int totalDetects) {
    return 'Specie lette: $totalSpecies | Occorrenze: $totalDetects';
  }

  @override
  String detectionsCountStr(int count) {
    return '$count rilevamenti';
  }

  @override
  String get protocol => 'Protocollo';

  @override
  String get stationaryPoint => 'Stazionario - Punto fisso';

  @override
  String get nocturnalFlightCall => 'Chiamata di volo notturna (NFC)';

  @override
  String get incidental => 'Incidental - Casuale';

  @override
  String get localityName => 'Nome Località *';

  @override
  String get requiredField => 'Campo obbligatorio';

  @override
  String get numberOfObservers => 'Numero Osservatori';

  @override
  String get additionalComments => 'Commenti Aggiuntivi';

  @override
  String get includeAudioFileNamesInComments =>
      'Includi nomi file audio nei commenti';

  @override
  String get readyForExport => 'Pronto per l\'esportazione';

  @override
  String get totalUniqueSpecies => 'Specie Totali (Univoche)';

  @override
  String get hourlyModeledChecklists => 'Checklist orarie modellate';

  @override
  String get averageConfidence => 'Confidenza Media';

  @override
  String get wizardInfoText =>
      'Premendo \"Genera CSV\", il file verrà compilato dividendo le stazioni per ora, pronto per essere caricato nel formato eBird.';

  @override
  String get statistics => 'Statistiche';

  @override
  String get systemLogs => 'Log di Sistema';

  @override
  String get systemTools => 'Strumenti di Sistema';

  @override
  String get systemControls => 'Controlli di Sistema';

  @override
  String get restart => 'Riavvia';

  @override
  String get restartRaspberryPi => 'Riavvia il Raspberry Pi';

  @override
  String get areYouSureYouWantToRestart =>
      'Sei sicuro di voler riavviare il sistema?';

  @override
  String get update => 'Aggiorna';

  @override
  String get updateBirdNetPi => 'Aggiorna BirdNET-Pi all\'ultima versione';

  @override
  String get doYouWantToUpdateBirdNet => 'Vuoi aggiornare BirdNET-Pi?';

  @override
  String get shutdown => 'Spegni';

  @override
  String get shutdownRaspberryPi => 'Spegni il Raspberry Pi';

  @override
  String get areYouSureYouWantToShutdown =>
      'Sei sicuro di voler spegnere il sistema?';

  @override
  String get clearAllData => 'Cancella Tutti i Dati';

  @override
  String get removeAllRecordingsAndDetections =>
      'Rimuovi tutte le registrazioni e detection';

  @override
  String get warningAllDataWillBeDeleted =>
      'ATTENZIONE: Tutti i dati verranno cancellati permanentemente. Continuare?';

  @override
  String get services => 'Servizi';

  @override
  String get liveAudioStream => 'Flusso audio dal vivo';

  @override
  String get birdNetAnalysis => 'Analisi BirdNET';

  @override
  String get birdNetRecording => 'Registrazione BirdNET';

  @override
  String get birdNetLog => 'Registro BirdNET';

  @override
  String get chartViewer => 'Visualizzatore di grafici';

  @override
  String get spectrogram => 'Spettrogramma';

  @override
  String get quickActions => 'Azioni Rapide';

  @override
  String get stopServices => 'Interrompere i servizi';

  @override
  String get restartServices => 'Riavvia Servizi';

  @override
  String get confirm => 'Conferma';

  @override
  String get execution => 'Esecuzione:';

  @override
  String get commandExecuted => '✅ Comando eseguito';

  @override
  String errorMsg(String error) {
    return '❌ Errore: $error';
  }

  @override
  String errorMsgSimple(String error) {
    return 'Errore $error';
  }

  @override
  String get settings => 'Impostazioni';

  @override
  String get basicSettings => 'Impostazioni Base';

  @override
  String get basicSettingsSubtitle =>
      'Configura orario, posizione, lingua e notifiche.';

  @override
  String get advancedSettings => 'Impostazioni Avanzate';

  @override
  String get advancedSettingsSubtitle =>
      'Configura audio, privacy, gestione disco e altro.';

  @override
  String get connection => 'Connessione';

  @override
  String get birdNetPiServerAddress => 'Indirizzo Server BirdNET-Pi';

  @override
  String get enterIpOrHostname =>
      'Inserisci l\'indirizzo IP o hostname del tuo Raspberry Pi';

  @override
  String get testInProgress => 'Test in corso...';

  @override
  String get saveAndTestConnection => 'Salva e Testa Connessione';

  @override
  String get deviceInformation => 'Informazioni Dispositivo';

  @override
  String get loading => 'Caricamento...';

  @override
  String get notConnected => 'Non connesso';

  @override
  String get configureServerAddress => 'Configura l\'indirizzo del server';

  @override
  String get latitude => 'Latitudine';

  @override
  String get longitude => 'Longitudine';

  @override
  String get locality => 'Località';

  @override
  String get stateProvince => 'Stato/Provincia';

  @override
  String get countryCode => 'Codice Paese';

  @override
  String get information => 'Informazioni';

  @override
  String get appVersion => 'Versione 1.0.0';

  @override
  String get appDescription =>
      'App companion per BirdNET-Pi. Monitora i rilevamenti di uccelli dal tuo Raspberry Pi.';

  @override
  String connectedTo(String url) {
    return '✅ Connesso a $url';
  }

  @override
  String cannotConnectTo(String url) {
    return '❌ Impossibile connettersi a $url';
  }

  @override
  String errorLoadingSettings(String error) {
    return 'Errore nel caricamento delle impostazioni: $error';
  }

  @override
  String get basicSettingsSavedSuccessfully =>
      'Impostazioni base salvate con successo';

  @override
  String get errorWhileSaving => 'Errore durante il salvataggio';

  @override
  String exceptionDuringSave(String error) {
    return 'Eccezione durante il salvataggio: $error';
  }

  @override
  String get model => 'Modello';

  @override
  String get selectAModel => 'Seleziona un modello:';

  @override
  String get speciesRangeModel => 'Modello gamma specie V2.4 - V2';

  @override
  String get speciesOccurrenceFrequencyThreshold =>
      'Soglia di frequenza di occorrenza della specie [0,0005, 0,99]:';

  @override
  String get location => 'Posizione';

  @override
  String get siteName => 'Nome del sito:';

  @override
  String get latitudeInput => 'Latitudine:';

  @override
  String get longitudeInput => 'Longitudine:';

  @override
  String get birdWeatherToken => 'Gettone BirdWeather:';

  @override
  String get notificationsApprise => 'Notifiche (Apprise)';

  @override
  String get appriseConfig => 'Configurazione delle notifiche di Apprise:';

  @override
  String get notificationTitle => 'Titolo della notifica:';

  @override
  String get notificationBody => 'Organismo di notifica:';

  @override
  String get notifyNewInfrequent =>
      'Notificare ogni nuova rilevazione di specie poco frequenti';

  @override
  String get notifyFirstDetectionOfDay =>
      'Avvisare ogni specie al primo rilevamento della giornata';

  @override
  String get notifyEachNewDetection => 'Notifica ogni nuovo rilevamento';

  @override
  String get sendWeeklyReport => 'Invia report settimanale';

  @override
  String get minTimeBetweenNotifications =>
      'Tempo minimo tra le notifiche della stessa specie (sec):';

  @override
  String get excludeTheseSpecies =>
      'Escludere queste specie (separate da virgole):';

  @override
  String get onlyNotifyForTheseSpecies =>
      'Notificare SOLO per queste specie (separate da virgole):';

  @override
  String get imageSource => 'Sorgente Immagini';

  @override
  String get imageProvider => 'Fornitore di immagini:';

  @override
  String get flickrApiKey => 'Chiave API di Flickr:';

  @override
  String get flickrFilterEmail => 'Cerca solo le foto di questo utente Flickr:';

  @override
  String get localization => 'Localizzazione';

  @override
  String get databaseLanguage => 'Lingua della banca dati:';

  @override
  String get otherInfo => 'Altre Info';

  @override
  String get infoSite => 'Sito informativo:';

  @override
  String get themeWeb => 'Tema Grafico (Web)';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get colorScheme => 'Schema Colori:';

  @override
  String get sfThreshHelp =>
      'Questo valore è usato dal modello per limitare l\'elenco delle possibili specie che cercherà di rilevare, data la frequenza minima di occorrenza. Una soglia dello 0.03 significa che per essere inclusa nell\'elenco, una specie deve, in media, essere presente in almeno il 3% delle liste eBird inviate storicamente per la tua posizione e settimana dell\'anno corrente. Più bassa è la soglia, più rare saranno le specie incluse.';

  @override
  String get birdWeatherHelp =>
      'BirdWeather è una mappa meteorologica per i suoni degli uccelli. Le stazioni di tutto il mondo forniscono flussi audio e video a BirdWeather dove vengono poi analizzati da BirdNET e confrontati con i dati di eBird Grid. NOTA: utilizzando il token BirdWeather, acconsenti a condividere i tuoi paesaggi sonori e rilevamenti con BirdWeather.';

  @override
  String get flickrHelp =>
      'Imposta la tua chiave API di Flickr per abilitare la visualizzazione delle immagini degli uccelli accanto ai rilevamenti. \'Cerca foto solo da questo utente Flickr\' consente di filtrare per un\'email specifica dell\'account.';

  @override
  String get databaseLangHelp =>
      'Modifica questo campo solo durante la configurazione iniziale!';

  @override
  String get infoSiteHelp =>
      'Seleziona da dove estrarre informazioni aggiuntive sulle specie. allaboutbirds.org è il valore predefinito; ebird.org ha più specie europee.';

  @override
  String get none => 'Nessuno';

  @override
  String get advancedSettingsSavedSuccessfully =>
      'Impostazioni avanzate salvate con successo';

  @override
  String get privacyRecordings => 'Privacy Registrazioni';

  @override
  String get privacyThreshold => 'Soglia privacy [0, 99]:';

  @override
  String get diskSpaceManagement => 'Gestione Spazio su Disco';

  @override
  String get whenDiskIsFull => 'Quando il disco è pieno:';

  @override
  String get purgeCapacity => 'Capacità di spurgo [soglia%]:';

  @override
  String get maxFilesToKeepPerSpecies =>
      'Numero massimo di file da conservare per specie (0 = disabilita):';

  @override
  String get audioSettings => 'Impostazioni Audio';

  @override
  String get alsaInputCaptureDevice =>
      'Dispositivo di acquisizione ingresso ALSA (scheda audio):';

  @override
  String get numberOfAudioChannels => 'Numero di canali audio da estrarre da:';

  @override
  String get overlap => 'Sovrapposizione (sec) [0, 2,9]:';

  @override
  String get audioFormat => 'Formato audio:';

  @override
  String get recordingLength => 'Durata della registrazione (sec):';

  @override
  String get extractionLength => 'Durata dell\'estrazione (sec):';

  @override
  String get rtspAudioSharing => 'Condivisione Audio RTSP';

  @override
  String get shareLiveAudioStream =>
      'URL dello stream RTSP (lascia vuoto per disabilitare)';

  @override
  String get playAudioStreamThroughWebUi =>
      'Riprodurre il flusso audio tramite l\'interfaccia utente Web?';

  @override
  String get caddyPassword => 'Password Caddy';

  @override
  String get appPassword => 'Password dell\'app:';

  @override
  String get customLogoImage => 'Immagine Logo Costumizzata';

  @override
  String get customImageUrl => 'URL immagine personalizzata:';

  @override
  String get customImageTitle => 'Titolo immagine personalizzata:';

  @override
  String get birdNetLiteModelSettings => 'Impostazioni Modello BirdNET-Lite';

  @override
  String get confidenceThreshold => 'Soglia di confidenza [0, 0,99]:';

  @override
  String get sensitivity => 'Sensibilità [0,5, 1,5]:';

  @override
  String get otherSettings => 'Altre Impostazioni';

  @override
  String get silenceUpdateIndicator =>
      'Disattiva l\'indicatore \"Aggiornamento disponibile\".';

  @override
  String get automaticUpdate => 'Aggiornamento automatico';

  @override
  String get saveRawSpectrograms => 'Salva spettrogrammi grezzi';

  @override
  String get generateLdfcsStandard => 'LDFCS (Standard Termico)';

  @override
  String get generateLdfcsIndices => 'LDFCS (Indici Acustici)';

  @override
  String get loggingLevels => 'Livelli di Logging';

  @override
  String get birdnetRecordingService => 'Servizio di registrazione BirdNET:';

  @override
  String get spectrogramViewerService =>
      'Servizio visualizzatore di spettrogrammi:';

  @override
  String get liveAudioStreamService => 'Servizio di streaming audio dal vivo:';

  @override
  String get speciesListsManagement => 'Gestione Liste Specie';

  @override
  String get inclusion => 'Inclusione';

  @override
  String get exclusion => 'Esclusione';

  @override
  String get whitelist => 'Lista bianca';

  @override
  String get speciesAlreadyInList => 'Specie già presente nella lista';

  @override
  String get listSavedSuccessfully => 'Lista salvata con successo';

  @override
  String get errorSavingList => 'Errore durante il salvataggio della lista';

  @override
  String errorLoadingList(String error) {
    return 'Errore durante il caricamento della lista:\n$error';
  }

  @override
  String get retry => 'Riprova';

  @override
  String get searchSpeciesHint =>
      'Cerca specie (es. Turdus merula_Common Blackbird)';

  @override
  String get loadingSpecies => 'Caricamento specie in corso...';

  @override
  String get errorLoadingSpecies => 'Errore nel caricamento delle specie';

  @override
  String get noSpeciesInThisList => 'Nessuna specie in questa lista.';

  @override
  String get removeFromList => 'Rimuovi dalla lista';

  @override
  String get saving => 'Salvataggio...';

  @override
  String get save => 'Salva';

  @override
  String get loginRequired => 'Login richiesto per questa azione';

  @override
  String get loginTitle => 'Autenticazione';

  @override
  String get loginSubtitle =>
      'Inserisci le credenziali per accedere alle funzioni protette.';

  @override
  String get username => 'Nome utente';

  @override
  String get password => 'Password';

  @override
  String get loginEmptyError => 'Inserisci username e password';

  @override
  String get loginInvalidError => 'Credenziali non valide';

  @override
  String get authenticated => 'Autenticato';

  @override
  String get signIn => 'Accedi';

  @override
  String get loggedInMessage => 'Sei attualmente autenticato.';

  @override
  String get logout => 'Esci';

  @override
  String get login => 'Login';

  @override
  String get audioStream => 'Flusso audio';

  @override
  String get pressPlayToListen => 'Premi play per ascoltare';

  @override
  String get loginToStart => 'Effettua il login con il 🔒 per iniziare';

  @override
  String get streamRequiresAuth =>
      'Lo stream richiede autenticazione. Tocca l\'icona 🔒 in alto a destra per effettuare il login.';

  @override
  String get liveAudioFootnote => 'Audio dal vivo BirdNET-Pi';

  @override
  String get unmute => 'Attiva audio';

  @override
  String get mute => 'Silenzia';

  @override
  String get resume => 'Riprendi';

  @override
  String get pause => 'Pausa';

  @override
  String get autoRefresh => 'Aggiornamento automatico';

  @override
  String get pressPlaySpectrogram =>
      'Premi ▶ per visualizzare lo spettrogramma';

  @override
  String get pressPlayRealtimeSpectrogram =>
      'Premi ▶ per avviare lo spettrogramma in tempo reale';

  @override
  String get loginThenPlay => 'Effettua il login con il 🔒 poi premi ▶';

  @override
  String get currentAnalyzing => 'Analisi Corrente';

  @override
  String get accessRestricted => 'Accesso riservato';

  @override
  String get loginToAccessSection =>
      'Effettua il login per accedere a questa sezione.';

  @override
  String get iframeNotSupported =>
      'Gli iframe sono supportati solo sulla versione web.';

  @override
  String get error => 'Errore';

  @override
  String get otherUtilities => 'Altre utility';

  @override
  String liveSeconds(int seconds) {
    return 'IN DIRETTA · ${seconds}s';
  }

  @override
  String get spectrogramNotAvailable => 'Spettrogramma non disponibile';

  @override
  String get ebirdCountIdentifier => 'N°';

  @override
  String get ebirdCountDefault => 'X';

  @override
  String get ebirdProtocolStationary => 'Stazionario';

  @override
  String get ebirdProtocolIncidental => 'Incidentale';

  @override
  String get ebirdProtocolNFC => 'P54';

  @override
  String get tooltipRefresh => 'Aggiorna';

  @override
  String get tooltipStop => 'Ferma';

  @override
  String get tooltipStart => 'Avvia';

  @override
  String get tooltipRestart => 'Riavvia';

  @override
  String get systemInfo => 'Info Sistema';

  @override
  String get fileManager => 'Gestore file';

  @override
  String get databaseMaintenance => 'Manutenzione Database';

  @override
  String get webTerminal => 'Terminale Web';

  @override
  String get tooltipOpenMenu => 'Apri menu';

  @override
  String get tooltipRefreshData => 'Aggiorna dati';

  @override
  String get tooltipPreviousDay => 'Giorno precedente';

  @override
  String get tooltipNextDay => 'Giorno successivo';

  @override
  String get tooltipPreviousWeek => 'Settimana precedente';

  @override
  String get tooltipNextWeek => 'Settimana successiva';

  @override
  String get tooltipDeleteRecording => 'Elimina registrazione';

  @override
  String get tooltipClearSearch => 'Cancella ricerca';

  @override
  String get tooltipCloseSearch => 'Chiudi ricerca';

  @override
  String get tooltipSearch => 'Cerca';

  @override
  String get tooltipPlay => 'Riproduci audio';

  @override
  String get tooltipPickDate => 'Scegli una data';

  @override
  String get passwordOptionalHint => 'Lascia vuoto se non impostata';

  @override
  String get systemStatus => 'Stato del Sistema';

  @override
  String get sysInfoUptime => 'Tempo di attività';

  @override
  String get sysInfoDisk => 'Disco';

  @override
  String get sysInfoMemory => 'Memoria';

  @override
  String get sysInfoCpuTemp => 'Temp. CPU';

  @override
  String get sysInfoBranch => 'Ramo';

  @override
  String sysInfoCommitsBehind(int count) {
    return '$count si impegna indietro';
  }

  @override
  String get sysInfoLoadingError => 'Errore caricamento info di sistema.';

  @override
  String get enable => 'Abilita';

  @override
  String get disable => 'Disabilita';

  @override
  String weekStr(int weekNumber, int year) {
    return 'Settimana $weekNumber - $year';
  }

  @override
  String get groupBySpecies => 'Raggruppa per Specie';

  @override
  String get groupByTime => 'Raggruppa per Ora';

  @override
  String get readOnWikipedia => 'Leggi su Wikipedia';

  @override
  String get loadingWikipedia => 'Caricamento informazioni da Wikipedia...';

  @override
  String get noWikipediaInfo =>
      'Nessuna informazione trovata su Wikipedia per questa specie.';

  @override
  String get searchSpecies => 'Cerca specie...';

  @override
  String get noResultsFound => 'Nessun risultato trovato';

  @override
  String get noSpeciesDetected => 'Nessuna specie rilevata';

  @override
  String get species => 'Specie';

  @override
  String get detections => 'Rilevamenti';

  @override
  String get maxConfidence => 'Massima Confidenza';

  @override
  String get topSpecies => 'Top Specie';

  @override
  String get fromDate => 'Dalla data';

  @override
  String get toDate => 'Alla data';

  @override
  String get fromTime => 'Dall\'ora';

  @override
  String get toTime => 'All\'ora';

  @override
  String get byPeriod => 'Per periodo';

  @override
  String get selectSpecies => 'Seleziona specie';

  @override
  String get allSpecies => 'Tutte le specie';

  @override
  String get search => 'Cerca';

  @override
  String occurrenceCount(int count) {
    return 'N. $count';
  }

  @override
  String get firstSeen => 'Primo Avvistamento (Sempre)';

  @override
  String get lastSeen => 'Ultimo Avvistamento (Sempre)';

  @override
  String get firstSeenPeriod => 'Primo Avvistamento (Periodo)';

  @override
  String get lastSeenPeriod => 'Ultimo Avvistamento (Periodo)';

  @override
  String get thirtyDaysTrend => 'Trend 30 Giorni';

  @override
  String get avgConfidence => 'Conf. Media';

  @override
  String get mySpecies => 'Le mie specie';

  @override
  String get bestDetection => 'Miglior Rilevamento';

  @override
  String get externalInfoLink => 'Scheda Esterna';

  @override
  String get includedListInfo =>
      'Attenzione! Se questa lista contiene una qualsiasi specie, il sistema riconoscerà SOLO quelle specie. Mantieni questa lista VUOTA a meno che tu non sia SOLO interessato a rilevare specie specifiche.';

  @override
  String get excludedListInfo =>
      'Una volta evidenziata la specie desiderata, fai clic su di essa e quindi fai clic su AGGIUNGI per escluderla.';

  @override
  String get whitelistInfo =>
      'Una volta evidenziata la specie desiderata, fai clic su di essa e quindi fai clic su AGGIUNGI per inserirla in whitelist. Questa specie verrà rilevata anche se al di sotto della Soglia di Frequenza di Occorrenza della Specie definita nelle impostazioni. Questo non è un modo di lavorare raccomandato: è preferibile provare prima entrambi i modelli di Occorrenza delle Specie (v1 e v2.4).';

  @override
  String get overnightRange => 'Fascia notturna (attraversa la mezzanotte)';

  @override
  String get resetFilters => 'Azzera i filtri';

  @override
  String invalidValueRange(num min, num max) {
    return 'Il valore deve essere compreso tra $min e $max';
  }

  @override
  String get speciesListTester => 'Tester Elenco Specie';

  @override
  String get previewSpeciesList => 'Anteprima Elenco Specie';

  @override
  String get threshold => 'Soglia:';

  @override
  String get sfThreshHelpExtended =>
      'Questo valore è usato dal modello per limitare l\'elenco delle possibili specie che cercherà di rilevare, data la frequenza minima di occorrenza. Una soglia dello 0.03 significa che per essere inclusa nell\'elenco, una specie deve, in media, essere presente in almeno il 3% delle liste eBird inviate storicamente per la tua posizione e settimana dell\'anno corrente. Più bassa è la soglia, più rare saranno le specie incluse.\n\n[Approfondimento tecnico qui](https://github.com/kahst/BirdNET-Analyzer/discussions/234)';

  @override
  String get sfThreshTesterHint =>
      'Se desideri sperimentare con questo valore di soglia e vedere quali specie entrano nell\'elenco, puoi utilizzare lo strumento Tester Elenco Specie qui sotto.';

  @override
  String get sfThreshTesterLegacyHint =>
      'Fai clic su \"Aggiorna Impostazioni\" in fondo a questa pagina per installare il file delle etichette appropriato, quindi torna qui e potrai utilizzare il Tester Elenco Specie.';

  @override
  String get appriseConfigHelp =>
      'Le notifiche Apprise possono essere configurate per oltre 90 servizi. Ogni servizio deve essere su una riga separata.\n\n**Esempi:**\n- `mailto://<user>:<password>@gmail.com`\n- `tgram://<bot_token>/<chat_id>`\n- `discord://<WebhookID>/<WebhookToken>`\n\n[Wiki completa di Apprise](https://github.com/caronc/apprise/wiki)';

  @override
  String get notificationVarsHelp =>
      'Puoi usare le seguenti variabili nel titolo e nel corpo:\n\n- `\$sciname`: Nome scientifico\n- `\$comname`: Nome comune\n- `\$confidencepct`: Punteggio di affidabilità in percentuale\n- `\$listenurl`: Link al rilevamento\n- `\$date`, `\$time`, `\$week`: Info data/ora\n- `\$image`: Immagine della specie\n- `\$reason`: Motivo della notifica';

  @override
  String get excludeSpeciesHelp =>
      'Escludi queste specie dalle notifiche (nomi comuni separati da virgola). Esempio: `Mourning Dove,American Crow`.';

  @override
  String get includeSpeciesHelp =>
      'Notifica SOLO per queste specie (nomi comuni separati da virgola).';

  @override
  String get serverUrl => 'URL del Server';

  @override
  String get pleaseEnterUrl => 'Inserisci l\'URL del server';

  @override
  String get serverUnreachable =>
      'Server irraggiungibile. Controlla l\'indirizzo e riprova.';

  @override
  String get welcomeToBirdNetPi => 'Benvenuto in BirdNET-Pi';

  @override
  String get enterServerUrlDescription =>
      'Per iniziare, inserisci l\'URL del tuo server BirdNET-Pi.';

  @override
  String get connect => 'Connetti';

  @override
  String get serverUpdatedSuccessfully => 'Server aggiornato con successo!';

  @override
  String get serverInformation => 'Informazioni Server';

  @override
  String get success => 'Operazione completata';

  @override
  String get noData => 'Nessun dato';

  @override
  String get trends => 'Tendenze';

  @override
  String get selectSpeciesToViewTrends =>
      'Seleziona una specie per visualizzare le tendenze';

  @override
  String speciesDetailsError(String error) {
    return 'Errore nei dettagli della specie: $error';
  }

  @override
  String get fromLabel => 'Da';

  @override
  String get toLabel => 'A';

  @override
  String get exportMenuLabel => 'Esporta';

  @override
  String get exportDataTitle => 'Esporta Dati';

  @override
  String get ebirdExportDesc => 'Flusso guidato per inviare checklist.';

  @override
  String get csvExport => 'Esporta in CSV';

  @override
  String get csvExportDesc => 'Dati grezzi filtrati per data e specie.';

  @override
  String get audioZipExport => 'Esporta Audio Giornaliero';

  @override
  String get audioZipExportDesc => 'Richiedi lo zip delle registrazioni.';

  @override
  String get zipManager => 'Gestione Zip';

  @override
  String get zipManagerDesc => 'Scarica o elimina gli zip sul server.';

  @override
  String get startDate => 'Data Inizio';

  @override
  String get endDate => 'Data Fine';

  @override
  String get filterBySpeciesOptional => 'Filtra per Specie (Opzionale)';

  @override
  String get selectedSpecies => 'Specie Selezionate';

  @override
  String get emptyIncludeAllSpecies => '* Se vuoto: include tutte le specie';

  @override
  String get executeExport => 'ESEGUI EXPORT';

  @override
  String get chooseFullDayText =>
      'Scegli il giorno di cui vuoi esportare le registrazioni:';

  @override
  String get requestZipGeneration => 'RICHIEDI GENERAZIONE ZIP';

  @override
  String get zipGenerationWarning =>
      '* L\'operazione potrebbe richiedere minuti. Potrai scaricare lo zip dalla sezione \"Gestione Zip\".';

  @override
  String get zipGenerationStarted =>
      'Generazione ZIP avviata. Sarà disponibile nella sezione Zip Manager.';

  @override
  String get refreshList => 'Aggiorna lista';

  @override
  String get downloadZip => 'Scarica';

  @override
  String get filterSpecies => 'Filtra Specie';

  @override
  String get allSpeciesWillBeExported => 'Tutte le specie verranno esportate.';

  @override
  String get export => 'Esporta';

  @override
  String get hourlyDistributionDetections =>
      'Distribuzione Oraria (Detections)';

  @override
  String get dayNightWeatherProfile => 'Profilo Giorno vs Notte (Meteo)';

  @override
  String get dailyDetections => 'Detections Giornaliere';

  @override
  String get temperatureUnitLabel => 'Temperatura (°C)';

  @override
  String get windSpeedUnitLabel => 'Vento (km/h)';

  @override
  String get densityMapSunInfo =>
      'Mappa di Densità (Oraria / Giornaliera) con Alba e Tramonto';

  @override
  String get externalSheet => 'Scheda Esterna';

  @override
  String get totalAllTime => 'Totale Sempre';

  @override
  String get detectionsLabel => 'Rilevazioni';

  @override
  String get maxConfidenceLabel => 'Massima Confidenza';

  @override
  String get averageConfidenceLabel => 'Confidenza Media';

  @override
  String get dayLegend => 'Giorno ☀️';

  @override
  String get nightLegend => 'Notte 🌙';

  @override
  String get weatherClear => 'Sereno';

  @override
  String get weatherCloudy => 'Nuvoloso';

  @override
  String get weatherFog => 'Nebbia';

  @override
  String get weatherRain => 'Pioggia';

  @override
  String get weatherSnow => 'Neve';

  @override
  String get weatherThunderstorm => 'Temporale';

  @override
  String get loadingAudioLabel => 'Caricamento audio...';

  @override
  String get errorLoadingAudioLabel => 'Errore caricamento audio';

  @override
  String get detectionsTotal => 'Rilevamenti';

  @override
  String get ebirdExportError =>
      'Si è verificato un errore durante la richiesta di generazione dello ZIP.';

  @override
  String get temperature => 'Temperatura';

  @override
  String get wind => 'Vento';

  @override
  String get dateLabel => 'Data';

  @override
  String get notAvailable => 'N/D';

  @override
  String get ldfcsStandardTitle => 'Spettrogramma a Lunga Durata (Standard)';

  @override
  String get ldfcsIndicesTitle =>
      'Spettrogramma a Lunga Durata (Indici Acustici)';

  @override
  String get ldfcsDescription =>
      'Visualizzazione delle 24 ore di registrazione';

  @override
  String get weeklyLdfcsStandard => 'LDFCS Settimanale (Standard)';

  @override
  String get weeklyLdfcsIndices => 'LDFCS Settimanale (Indici Acustici)';

  @override
  String get monthlyLdfcsStandard => 'LDFCS Mensile (Standard)';

  @override
  String get monthlyLdfcsIndices => 'LDFCS Mensile (Indici Acustici)';

  @override
  String get dailyInsightsTitle => 'Approfondimenti Giornalieri';

  @override
  String get weeklyInsightsTitle => 'Approfondimenti Settimanali';

  @override
  String get monthlyInsightsTitle => 'Approfondimenti Mensili';

  @override
  String get hourlyActivityTitle => 'Attività Oraria';

  @override
  String get speciesDiversityTitle => 'Diversità Specie';

  @override
  String get others => 'Altre';

  @override
  String get detShort => 'DET';

  @override
  String get backupRestore => 'Backup & Ripristino';

  @override
  String get backupRestoreSubtitle =>
      'Gestisci i backup del database e delle registrazioni.';

  @override
  String get backup => 'Backup';

  @override
  String get restore => 'Ripristina';

  @override
  String get createBackup => 'Crea Nuovo Archivio';

  @override
  String get generatingBackup => 'Generazione dell\'archivio in corso...';

  @override
  String get availableBackups => 'Archivi di Backup Disponibili';

  @override
  String get noBackupsAvailable => 'Nessun archivio di backup trovato';

  @override
  String get backupCompleted => 'Completato';

  @override
  String get downloadBackup => 'Scarica';

  @override
  String get restoreBackup => 'Ripristina Backup';

  @override
  String backupSize(String size) {
    return 'Dimensione: $size';
  }

  @override
  String get backupWarning =>
      'Attenzione: la generazione del backup potrebbe richiedere diversi minuti.';

  @override
  String get restoreWarning =>
      'Attenzione: il ripristino sovrascriverà i dati attuali e riavvierà i servizi.';

  @override
  String get selectBackupFile => 'Seleziona file di backup (.tar)';

  @override
  String get restoreStarted =>
      'Ripristino avviato. Il sistema si riavvierà a breve.';

  @override
  String get errorRestoring => 'Errore durante il ripristino.';

  @override
  String get restoreFtpInstructions =>
      'Nota: Per file di backup molto grandi, si consiglia di caricare l\'archivio manualmente via FTP/SFTP nella cartella /home/[user]/BirdSongs/Restore/restore.tar prima di cliccare su avvia.';

  @override
  String get uploadCancel => 'Annulla Caricamento';

  @override
  String ldfcsImagesAvailable(int count) {
    return '$count immagini disponibili';
  }

  @override
  String get chartDataNotAvailable => 'Dati del grafico non disponibili';

  @override
  String errorDeletingBackup(String error) {
    return 'Errore durante l\'eliminazione: $error';
  }

  @override
  String get confirmDeleteBackup =>
      'Sei sicuro di voler eliminare questo backup?';

  @override
  String get selectValidTarFile => 'Per favore seleziona un file .tar valido';

  @override
  String get uploadCancelled => 'Caricamento annullato';

  @override
  String errorUploadingBackup(String error) {
    return 'Errore durante l\'upload: $error';
  }

  @override
  String get validationContent => 'Validazione contenuto:';

  @override
  String get startRestore => 'AVVIA RIPRISTINO';

  @override
  String get fullscreenTooltip => 'Schermo intero';

  @override
  String get deleteArchiveTooltip => 'Elimina archivio';

  @override
  String get gain => 'Guadagno';

  @override
  String get delayLabel => 'Ritardo';

  @override
  String get downloadError => 'Errore download';

  @override
  String get startingRestore => 'Avvio ripristino...';

  @override
  String get geomodelV3Info =>
      'Utilizza BirdNET+ Geomodel V3.0 per il filtro specie per posizione e settimana';

  @override
  String get v3ExtraClassesTitle => 'Classi aggiuntive (BirdNET+ V3.0)';

  @override
  String get v3ExtraClassesSubtitle =>
      'Gli uccelli (Aves) sono sempre attivi. Seleziona eventuali altre classi sonore da rilevare:';

  @override
  String get taxonAmphibia => 'Anfibi';

  @override
  String get taxonInsecta => 'Insetti';

  @override
  String get taxonMammalia => 'Mammiferi';

  @override
  String get taxonReptilia => 'Rettili';

  @override
  String get taxonActinopterygii => 'Pesci';

  @override
  String get taxonArachnida => 'Aracnidi';

  @override
  String get taxonAnthropogenic => 'Suoni antropogenici';

  @override
  String get taxonGeophony => 'Geofonia (Fuoco)';

  @override
  String get taxonMusic => 'Musica';

  @override
  String get v3ChunkDuration => 'Durata chunk (secondi)';

  @override
  String get v3ChunkDurationHelp =>
      'Durata della finestra audio analizzata da BirdNET+ V3.0. 3s offre maggiore risoluzione temporale; 5s riduce il carico CPU di circa il 40% su registrazioni da 15s (meno chunk per file).';

  @override
  String get v3Threads => 'Thread CPU';

  @override
  String get v3ThreadsHelp =>
      'Numero di thread CPU usati dall\'interprete TFLite per BirdNET+ V3.0. Su Raspberry Pi 4, 2 thread (o 1 per il minimo carico/temperatura) offrono la migliore efficienza senza saturare tutti e 4 i core.';

  @override
  String get wpVocalizationEnabled =>
      'Etichettatura vocalizzazioni WP (Song / Flight Call / Call)';

  @override
  String get wpVocalizationEnabledSubtitle =>
      'Usa il modello cappello ONNX del Paleartico Occidentale sugli embedding di BirdNET+ V3.0 per etichettare le rilevazioni come Song, Flight Call o Call senza alterare i conteggi specie.';

  @override
  String get wpVocMinConf => 'Confidenza minima vocalizzazione [0.35 - 0.95]';

  @override
  String get wpVocMinConfHelp =>
      'Probabilità minima richiesta per assegnare un\'etichetta vocale (Song, Flight Call, Call). Sotto questa soglia la rilevazione viene salvata senza etichetta vocale (consigliato: 0.65).';

  @override
  String get vocalizationSong => 'Canto';

  @override
  String get vocalizationFlightCall => 'In volo';

  @override
  String get vocalizationCall => 'Richiamo';

  @override
  String get vocalizationAll => 'Tutte';

  @override
  String get vocalizationUnclassified => 'Non classificate';

  @override
  String get vocalizationsInPeriod => 'Vocalizzazioni nel periodo';

  @override
  String get timelineTotal => 'Totale';

  @override
  String get timelineByVocalization => 'Per vocalizzazione';

  @override
  String get geoFilterEnabled => 'Filtro geografico e stagionale (Geomodel)';

  @override
  String get geoFilterEnabledSubtitle =>
      'Filtra le rilevazioni in base a coordinate e settimana dell\'anno. Disattivalo per escludere il geomodel mantenendo coordinate reali per meteo, alba/tramonto ed esportazioni.';
}
