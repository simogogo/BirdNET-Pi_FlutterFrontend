// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'BirdNET-Pi';

  @override
  String get birdMonitoring => 'Monitoreo de Aves';

  @override
  String get home => 'Inicio';

  @override
  String get today => 'Hoy';

  @override
  String get recordings => 'Grabaciones';

  @override
  String get liveStream => 'Transmisión en Vivo';

  @override
  String get liveSpectrogram => 'Espectrograma en Vivo';

  @override
  String get speciesManagement => 'GESTIÓN DE ESPECIES';

  @override
  String get inclusionList => 'Lista de Inclusión';

  @override
  String get exclusionList => 'Lista de Exclusión';

  @override
  String get analysisLog => 'Log de Análisis';

  @override
  String get openWebInterface => 'Abrir Interfaz Web';

  @override
  String get loadingLiveSpectrogram => 'Cargando espectrograma en vivo...';

  @override
  String get spectrogramInstruction =>
      'Si el audio no comienza automáticamente, por favor interactúe con la página o revise los permisos de su navegador.';

  @override
  String get configureServerFirst =>
      'Primero configure la dirección del servidor en Configuración';

  @override
  String get recentDetections => 'Detecciones Recientes';

  @override
  String get latestDetection => 'Última detección';

  @override
  String get audioFile => 'Archivo de Audio';

  @override
  String get playing => 'Reproduciendo';

  @override
  String get noDetectionsToday => 'No hay detecciones hoy';

  @override
  String get systemListening => 'El sistema está escuchando...';

  @override
  String get errorOccurred => 'Ocurrió un error';

  @override
  String get overview => 'Resumen';

  @override
  String get detectionsAllTime => 'Detecciones\ntotal';

  @override
  String get detectionsToday => 'Detecciones\nhoy';

  @override
  String get detectionsLastHour => 'Detecciones\núltima hora';

  @override
  String get speciesToday => 'Especies\nhoy';

  @override
  String get speciesAllTime => 'Especies\ntotal';

  @override
  String get statsLoadingError => 'Error al cargar estadísticas';

  @override
  String get todaysDetections => 'Detecciones de Hoy';

  @override
  String get noDetectionsForSpecies => 'No hay detecciones para esta especie.';

  @override
  String get removeFilter => 'Quitar filtro';

  @override
  String detectionsCount(int count) {
    return '$count detecciones';
  }

  @override
  String get filterDetections => 'Filtrar detecciones';

  @override
  String get minimumConfidenceThreshold => 'Umbral mínimo de confianza';

  @override
  String get reset => 'Restablecer';

  @override
  String get apply => 'Aplicar';

  @override
  String get charts => 'Gráficos';

  @override
  String get daily => 'Diario';

  @override
  String get weekly => 'Semanal';

  @override
  String get monthly => 'Mensual';

  @override
  String get detectionsBySpecies => 'Detecciones por especie';

  @override
  String get hourlyDistribution => 'Distribución horaria';

  @override
  String get noChartAvailable => 'No hay gráfico disponible';

  @override
  String get weeklyReport => 'Informe Semanal';

  @override
  String get monthlyReport => 'Informe Mensual';

  @override
  String get newSpecies => 'Nueva especie';

  @override
  String get newFemale => '¡Nuevo!';

  @override
  String get identifiedSpecies => 'Especies identificadas';

  @override
  String get byDate => 'Por fecha';

  @override
  String get bySpecies => 'Por especie';

  @override
  String exportToEbird(String date) {
    return 'Exportar a eBird ($date)';
  }

  @override
  String get noRecordings => 'No hay grabaciones';

  @override
  String get deleteRecording => 'Eliminar grabación';

  @override
  String deleteRecordingConfirmation(String name, String date, String time) {
    return '¿Quieres eliminar \"$name\" del $date $time?';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get noSpeciesFound => 'No se encontraron especies.';

  @override
  String get unknown => 'Desconocido';

  @override
  String get noRecordingsAvailable => 'No hay grabaciones disponibles.';

  @override
  String get play => 'Reproducir';

  @override
  String get changeId => 'Cambiar ID';

  @override
  String get protect => 'Proteger';

  @override
  String get unprotect => 'Desproteger';

  @override
  String get download => 'Descargar';

  @override
  String get cannotDownloadFile => 'No se puede descargar el archivo';

  @override
  String get errorLoading => 'Error al cargar';

  @override
  String get autoDetectionsViaBirdNet =>
      'Detecciones automáticas vía BirdNET-Pi...';

  @override
  String get downloadStartedSuccessfully =>
      '¡La descarga comenzó exitosamente!';

  @override
  String get cannotDownloadCsv => 'No se puede descargar CSV.';

  @override
  String get zipDownloadInProgress => 'Descarga ZIP en curso...';

  @override
  String get cannotOpenZipUrl => 'No se puede abrir la URL para descargar ZIP';

  @override
  String get serverDidNotReturnDownloadUrl =>
      'El servidor no devolvió la URL de descarga.';

  @override
  String get unknownError => 'Error desconocido';

  @override
  String get serverError => 'Error del servidor';

  @override
  String get ebirdExport => 'Exportación eBird';

  @override
  String get generateCsvForEbird => 'Generar CSV para eBird';

  @override
  String get downloadAudioZip => 'Generar archivos ZIP de audio para eBird';

  @override
  String get close => 'Cerrar';

  @override
  String get continueStep => 'Continuar';

  @override
  String get back => 'Atrás';

  @override
  String get review => 'Revisión';

  @override
  String get configuration => 'Configuración';

  @override
  String get summary => 'Resumen';

  @override
  String get autoRemoveLessThan80 => 'Eliminar automáticamente < 80%';

  @override
  String speciesRead(int totalSpecies, int totalDetects) {
    return 'Especies leídas: $totalSpecies | Ocurrencias: $totalDetects';
  }

  @override
  String detectionsCountStr(int count) {
    return '$count detecciones';
  }

  @override
  String get protocol => 'Protocolo';

  @override
  String get stationaryPoint => 'Estacionario - Punto fijo';

  @override
  String get nocturnalFlightCall => 'Llamada de vuelo nocturno (NFC)';

  @override
  String get incidental => 'Incidental';

  @override
  String get localityName => 'Nombre de la localidad *';

  @override
  String get requiredField => 'Campo obligatorio';

  @override
  String get numberOfObservers => 'Número de observadores';

  @override
  String get additionalComments => 'Comentarios adicionales';

  @override
  String get includeAudioFileNamesInComments =>
      'Incluir nombres de archivos de audio en los comentarios';

  @override
  String get readyForExport => 'Listo para exportar';

  @override
  String get totalUniqueSpecies => 'Especies totales (únicas)';

  @override
  String get hourlyModeledChecklists =>
      'Listas de verificación modeladas por horas';

  @override
  String get averageConfidence => 'Confianza promedio';

  @override
  String get wizardInfoText =>
      'Al presionar \"Generar CSV\", el archivo se compilará dividiendo las estaciones por horas, listo para ser cargado en eBird.';

  @override
  String get statistics => 'Estadísticas';

  @override
  String get systemLogs => 'Logs del Sistema';

  @override
  String get systemTools => 'Herramientas del Sistema';

  @override
  String get systemControls => 'Controles del Sistema';

  @override
  String get restart => 'Reiniciar';

  @override
  String get restartRaspberryPi => 'Reinicie la Raspberry Pi';

  @override
  String get areYouSureYouWantToRestart =>
      '¿Está seguro de que desea reiniciar el sistema?';

  @override
  String get update => 'Actualizar';

  @override
  String get updateBirdNetPi => 'Actualice BirdNET-Pi a la última versión';

  @override
  String get doYouWantToUpdateBirdNet => '¿Quieres actualizar BirdNET-Pi?';

  @override
  String get shutdown => 'Apagar';

  @override
  String get shutdownRaspberryPi => 'Apagar la Raspberry Pi';

  @override
  String get areYouSureYouWantToShutdown =>
      '¿Está seguro de que desea apagar el sistema?';

  @override
  String get clearAllData => 'Borrar todos los datos';

  @override
  String get removeAllRecordingsAndDetections =>
      'Eliminar todas las grabaciones y detecciones';

  @override
  String get warningAllDataWillBeDeleted =>
      'ADVERTENCIA: Todos los datos se eliminarán permanentemente. ¿Continuar?';

  @override
  String get services => 'Servicios';

  @override
  String get liveAudioStream => 'Transmisión de audio en vivo';

  @override
  String get birdNetAnalysis => 'Análisis BirdNET';

  @override
  String get birdNetRecording => 'Grabación BirdNET';

  @override
  String get birdNetLog => 'Registro de BirdNET';

  @override
  String get chartViewer => 'Visor de gráficos';

  @override
  String get spectrogram => 'Espectrograma';

  @override
  String get quickActions => 'Acciones rápidas';

  @override
  String get stopServices => 'Detener servicios';

  @override
  String get restartServices => 'Reiniciar servicios';

  @override
  String get confirm => 'Confirmar';

  @override
  String get execution => 'Ejecución:';

  @override
  String get commandExecuted => '✅ Comando ejecutado';

  @override
  String errorMsg(String error) {
    return '❌ Error: $error';
  }

  @override
  String errorMsgSimple(String error) {
    return 'Error $error';
  }

  @override
  String get settings => 'Ajustes';

  @override
  String get basicSettings => 'Ajustes básicos';

  @override
  String get basicSettingsSubtitle =>
      'Configure la hora, la ubicación, el idioma y las notificaciones.';

  @override
  String get advancedSettings => 'Ajuster avanzados';

  @override
  String get advancedSettingsSubtitle =>
      'Configure audio, privacidad, administración de discos y más.';

  @override
  String get connection => 'Conexión';

  @override
  String get birdNetPiServerAddress => 'Dirección del servidor BirdNET-Pi';

  @override
  String get enterIpOrHostname =>
      'Ingrese la dirección IP o el nombre de host de su Raspberry Pi';

  @override
  String get testInProgress => 'Prueba en progreso...';

  @override
  String get saveAndTestConnection => 'Guardar y probar la conexión';

  @override
  String get deviceInformation => 'Información del dispositivo';

  @override
  String get loading => 'Cargando...';

  @override
  String get notConnected => 'No conectado';

  @override
  String get configureServerAddress => 'Configurar la dirección del servidor';

  @override
  String get latitude => 'Latitud';

  @override
  String get longitude => 'Longitud';

  @override
  String get locality => 'Localidad';

  @override
  String get stateProvince => 'Estado/Provincia';

  @override
  String get countryCode => 'Código de país';

  @override
  String get information => 'Información';

  @override
  String get appVersion => 'Versión 1.0.0';

  @override
  String get appDescription =>
      'Aplicación complementaria para BirdNET-Pi. Supervise las detecciones de aves desde su Raspberry Pi.';

  @override
  String connectedTo(String url) {
    return '✅ Conectado a $url';
  }

  @override
  String cannotConnectTo(String url) {
    return '❌ No se puede conectar a $url';
  }

  @override
  String errorLoadingSettings(String error) {
    return 'Error al cargar ajustes: $error';
  }

  @override
  String get basicSettingsSavedSuccessfully =>
      'Ajustes básicos guardados con éxito';

  @override
  String get errorWhileSaving => 'Error al guardar';

  @override
  String exceptionDuringSave(String error) {
    return 'Excepción al guardar: $error';
  }

  @override
  String get model => 'Modelo';

  @override
  String get selectAModel => 'Seleccione un modelo:';

  @override
  String get speciesRangeModel => 'Modelo de gama de especies V2.4 - V2';

  @override
  String get speciesOccurrenceFrequencyThreshold =>
      'Umbral de frecuencia de aparición de especies [0,0005, 0,99]:';

  @override
  String get location => 'Ubicación';

  @override
  String get siteName => 'Nombre del sitio:';

  @override
  String get latitudeInput => 'Latitud:';

  @override
  String get longitudeInput => 'Longitud:';

  @override
  String get birdWeatherToken => 'Token BirdWeather:';

  @override
  String get notificationsApprise => 'Notificaciones (Apprise)';

  @override
  String get appriseConfig => 'Configuración de notificaciones informativas:';

  @override
  String get notificationTitle => 'Título de la notificación:';

  @override
  String get notificationBody => 'Cuerpo de la notificación:';

  @override
  String get notifyNewInfrequent =>
      'Notificar cada nueva detección de especies poco frecuentes';

  @override
  String get notifyFirstDetectionOfDay =>
      'Notificar a cada especie la primera detección del día.';

  @override
  String get notifyEachNewDetection => 'Notificar cada nueva detección';

  @override
  String get sendWeeklyReport => 'Enviar informe semanal';

  @override
  String get minTimeBetweenNotifications =>
      'Tiempo mínimo entre notificaciones de la misma especie (seg):';

  @override
  String get excludeTheseSpecies =>
      'Excluya estas especies (separadas por comas):';

  @override
  String get onlyNotifyForTheseSpecies =>
      'Notificar SÓLO para estas especies (separadas por comas):';

  @override
  String get imageSource => 'Fuente de la imagen';

  @override
  String get imageProvider => 'Proveedor de imágenes:';

  @override
  String get flickrApiKey => 'Clave API de Flickr:';

  @override
  String get flickrFilterEmail =>
      'Buscar sólo fotos de este usuario de Flickr:';

  @override
  String get localization => 'Localización';

  @override
  String get databaseLanguage => 'Idioma de la base de datos:';

  @override
  String get otherInfo => 'Otra info';

  @override
  String get infoSite => 'Sitio de información:';

  @override
  String get themeWeb => 'Tema gráfico (Web)';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get colorScheme => 'Esquema de colores:';

  @override
  String get sfThreshHelp =>
      'El modelo utiliza este valor para restringir la lista de posibles especies que intentará detectar, dada la frecuencia mínima de aparición. Un umbral de 0,03 significa que para que una especie sea incluida en esta lista, debe, en promedio, aparecer en al menos el 3% de las listas de eBird enviadas históricamente para su latitud/longitud/semana actual del año. Entonces, cuanto más bajo sea el umbral, más raras serán las especies que incluirá.';

  @override
  String get birdWeatherHelp =>
      'BirdWeather es un mapa meteorológico para sonidos de pájaros. Estaciones de todo el mundo suministran transmisiones de audio y video a BirdWeather, donde luego BirdNET las analiza y las compara con los datos de eBird Grid. NOTA: Al utilizar su token BirdWeather, usted acepta compartir sus paisajes sonoros y detecciones con BirdWeather.';

  @override
  String get flickrHelp =>
      'Configure su clave API de Flickr para habilitar la visualización de imágenes de aves junto a las detecciones. \'Buscar sólo fotos de este usuario de Flickr\' permite filtrar por una cuenta de correo electrónico específica.';

  @override
  String get databaseLangHelp =>
      '¡Modifique esto solo en la configuración inicial!';

  @override
  String get infoSiteHelp =>
      'Seleccione de dónde obtener información adicional sobre especies. allaboutbirds.org es el valor predeterminado; ebird.org tiene más especies europeas.';

  @override
  String get none => 'Ninguno';

  @override
  String get advancedSettingsSavedSuccessfully =>
      'Ajustes avanzados guardados con éxito';

  @override
  String get privacyRecordings => 'Privacidad de las grabaciones';

  @override
  String get privacyThreshold => 'Umbral de privacidad [0, 99]:';

  @override
  String get diskSpaceManagement => 'Gestión de espacio en disco';

  @override
  String get whenDiskIsFull => 'Cuando el disco esté lleno:';

  @override
  String get purgeCapacity => 'Capacidad de purga [% umbral]:';

  @override
  String get maxFilesToKeepPerSpecies =>
      'Máximo de archivos para conservar por especie (0 = deshabilitar):';

  @override
  String get audioSettings => 'Ajustes de audio';

  @override
  String get alsaInputCaptureDevice =>
      'Dispositivo de captura de entrada ALSA (Tarjeta de sonido):';

  @override
  String get numberOfAudioChannels =>
      'Número de canales de audio de los que extraer:';

  @override
  String get overlap => 'Solapamiento (seg) [0, 2.9]:';

  @override
  String get audioFormat => 'Formato de audio:';

  @override
  String get recordingLength => 'Longitud de grabación (seg):';

  @override
  String get extractionLength => 'Longitud de extracción (seg):';

  @override
  String get rtspAudioSharing => 'Compartir audio RTSP';

  @override
  String get shareLiveAudioStream =>
      'URL del flujo RTSP (dejar vacío para deshabilitar)';

  @override
  String get playAudioStreamThroughWebUi =>
      '¿Reproducir transmisión de audio a través de la interfaz de usuario web?';

  @override
  String get caddyPassword => 'Contraseña Caddy';

  @override
  String get appPassword => 'Contraseña de la app:';

  @override
  String get customLogoImage => 'Logotipo personalizado';

  @override
  String get customImageUrl => 'URL de imagen personalizada:';

  @override
  String get customImageTitle => 'Título de imagen personalizado:';

  @override
  String get birdNetLiteModelSettings =>
      'Configuración del modelo BirdNET-Lite';

  @override
  String get confidenceThreshold => 'Umbral de confianza [0, 0,99]:';

  @override
  String get sensitivity => 'Sensibilidad [0,5, 1,5]:';

  @override
  String get otherSettings => 'Otras configuraciones';

  @override
  String get silenceUpdateIndicator =>
      'Silenciar el indicador \"Actualización disponible\"';

  @override
  String get automaticUpdate => 'Actualización automática';

  @override
  String get saveRawSpectrograms => 'Guardar espectrogramas RAW';

  @override
  String get generateLdfcsStandard => 'LDFCS (Térmico Estándar)';

  @override
  String get generateLdfcsIndices => 'LDFCS (Índices Acústicos)';

  @override
  String get loggingLevels => 'Niveles de registro';

  @override
  String get birdnetRecordingService => 'Servicio de grabación BirdNET:';

  @override
  String get spectrogramViewerService => 'Servicio de visor de espectrogramas:';

  @override
  String get liveAudioStreamService =>
      'Servicio de transmisión de audio en vivo:';

  @override
  String get speciesListsManagement => 'Gestión de listas de especies';

  @override
  String get inclusion => 'Inclusión';

  @override
  String get exclusion => 'Exclusión';

  @override
  String get whitelist => 'Lista blanca';

  @override
  String get speciesAlreadyInList => 'La especie ya está en la lista';

  @override
  String get listSavedSuccessfully => 'Lista guardada con éxito';

  @override
  String get errorSavingList => 'Error al guardar la lista';

  @override
  String errorLoadingList(String error) {
    return 'Error al cargar la lista:\\n$error';
  }

  @override
  String get retry => 'Reintentar';

  @override
  String get searchSpeciesHint =>
      'Buscar especies (por ejemplo, Turdus merula_Mirlo común)';

  @override
  String get loadingSpecies => 'Cargando especies...';

  @override
  String get errorLoadingSpecies => 'Error al cargar especies';

  @override
  String get noSpeciesInThisList => 'No hay especies en esta lista.';

  @override
  String get removeFromList => 'Eliminar de la lista';

  @override
  String get saving => 'Guardando...';

  @override
  String get save => 'Guardar';

  @override
  String get loginRequired => 'Se requiere inicio de sesión para esta acción';

  @override
  String get loginTitle => 'Autenticación';

  @override
  String get loginSubtitle =>
      'Ingrese sus credenciales para acceder a funciones protegidas.';

  @override
  String get username => 'Usuario';

  @override
  String get password => 'Contraseña';

  @override
  String get loginEmptyError =>
      'Por favor ingrese nombre de usuario y contraseña';

  @override
  String get loginInvalidError => 'Credenciales no válidas';

  @override
  String get authenticated => 'Autenticado';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get loggedInMessage => 'Actualmente estás autenticado.';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get audioStream => 'Transmisión de audio';

  @override
  String get pressPlayToListen => 'Presione reproducir para escuchar';

  @override
  String get loginToStart => 'Inicia sesión con 🔒 para comenzar';

  @override
  String get streamRequiresAuth =>
      'La transmisión requiere autenticación. Toca el ícono 🔒 en la parte superior derecha para iniciar sesión.';

  @override
  String get liveAudioFootnote => 'Audio en vivo BirdNET-Pi';

  @override
  String get unmute => 'Activar sonido';

  @override
  String get mute => 'Silenciar';

  @override
  String get resume => 'Reanudar';

  @override
  String get pause => 'Pausa';

  @override
  String get autoRefresh => 'Actualización automática';

  @override
  String get pressPlaySpectrogram => 'Presione ▶ para ver el espectrograma';

  @override
  String get pressPlayRealtimeSpectrogram =>
      'Presione ▶ para iniciar el espectrograma en tiempo real';

  @override
  String get loginThenPlay => 'Inicie sesión con 🔒 y luego presione ▶';

  @override
  String get currentAnalyzing => 'Analizando actualmente';

  @override
  String get accessRestricted => 'Acceso restringido';

  @override
  String get loginToAccessSection =>
      'Inicie sesión para acceder a esta sección.';

  @override
  String get iframeNotSupported =>
      'Los iframes son estrictamente compatibles con la versión web.';

  @override
  String get error => 'Error';

  @override
  String get otherUtilities => 'Otras utilidades';

  @override
  String liveSeconds(int seconds) {
    return 'EN VIVO · ${seconds}s';
  }

  @override
  String get spectrogramNotAvailable => 'Espectrograma no disponible';

  @override
  String get ebirdCountIdentifier => 'Nº';

  @override
  String get ebirdCountDefault => 'incógnita';

  @override
  String get ebirdProtocolStationary => 'Estacionario';

  @override
  String get ebirdProtocolIncidental => 'Incidental';

  @override
  String get ebirdProtocolNFC => 'P54';

  @override
  String get tooltipRefresh => 'Actualizar';

  @override
  String get tooltipStop => 'Detener';

  @override
  String get tooltipStart => 'Iniciar';

  @override
  String get tooltipRestart => 'Reiniciar';

  @override
  String get systemInfo => 'Info del sistema';

  @override
  String get fileManager => 'Gestor de archivos';

  @override
  String get databaseMaintenance => 'Mantenimiento de base de datos';

  @override
  String get webTerminal => 'Terminal web';

  @override
  String get tooltipOpenMenu => 'Abrir menú';

  @override
  String get tooltipRefreshData => 'Actualizar datos';

  @override
  String get tooltipPreviousDay => 'dia anterior';

  @override
  String get tooltipNextDay => 'dia siguiente';

  @override
  String get tooltipPreviousWeek => 'Semana anterior';

  @override
  String get tooltipNextWeek => 'La próxima semana';

  @override
  String get tooltipDeleteRecording => 'Eliminar grabación';

  @override
  String get tooltipClearSearch => 'Borrar búsqueda';

  @override
  String get tooltipCloseSearch => 'Cerrar búsqueda';

  @override
  String get tooltipSearch => 'Buscar';

  @override
  String get tooltipPlay => 'Reproducir audio';

  @override
  String get tooltipPickDate => 'Elegir fecha';

  @override
  String get passwordOptionalHint => 'Dejar vacío si no está configurado';

  @override
  String get systemStatus => 'Estado del sistema';

  @override
  String get sysInfoUptime => 'Tiempo de actividad';

  @override
  String get sysInfoDisk => 'Disco';

  @override
  String get sysInfoMemory => 'Memoria';

  @override
  String get sysInfoCpuTemp => 'Temp. CPU';

  @override
  String get sysInfoBranch => 'Rama';

  @override
  String sysInfoCommitsBehind(int count) {
    return '$count se compromete detrás';
  }

  @override
  String get sysInfoLoadingError =>
      'No se pudo cargar la información del sistema.';

  @override
  String get enable => 'Activar';

  @override
  String get disable => 'Desactivar';

  @override
  String weekStr(int weekNumber, int year) {
    return 'Semana $weekNumber - $year';
  }

  @override
  String get groupBySpecies => 'Agrupar por especie';

  @override
  String get groupByTime => 'Agrupar por tiempo';

  @override
  String get readOnWikipedia => 'Leer en Wikipedia';

  @override
  String get loadingWikipedia => 'Cargando información de Wikipedia...';

  @override
  String get noWikipediaInfo =>
      'No se encontró información en Wikipedia para esta especie.';

  @override
  String get searchSpecies => 'Buscar especies...';

  @override
  String get noResultsFound => 'No se encontraron resultados';

  @override
  String get noSpeciesDetected => 'No se detectaron especies';

  @override
  String get species => 'Especies';

  @override
  String get detections => 'Detecciones';

  @override
  String get maxConfidence => 'Máx. Confianza';

  @override
  String get topSpecies => 'Especies principales';

  @override
  String get fromDate => 'Desde fecha';

  @override
  String get toDate => 'Hasta fecha';

  @override
  String get fromTime => 'Desde hora';

  @override
  String get toTime => 'Hasta hora';

  @override
  String get byPeriod => 'Por período';

  @override
  String get selectSpecies => 'Seleccionar especies';

  @override
  String get allSpecies => 'Todas las especies';

  @override
  String get search => 'Buscar';

  @override
  String occurrenceCount(int count) {
    return 'norte. $count';
  }

  @override
  String get firstSeen => 'Visto por primera vez';

  @override
  String get lastSeen => 'Visto por última vez';

  @override
  String get firstSeenPeriod => 'Visto por primera vez (punto)';

  @override
  String get lastSeenPeriod => 'Visto por última vez (punto)';

  @override
  String get thirtyDaysTrend => 'Tendencia 30 días';

  @override
  String get avgConfidence => 'Conf. Media';

  @override
  String get mySpecies => 'Mis Especies';

  @override
  String get bestDetection => 'Mejor Detección';

  @override
  String get externalInfoLink => 'Información Externa';

  @override
  String get includedListInfo =>
      '¡Advertencia! Si esta lista contiene CUALQUIER especie, el sistema SOLO reconocerá a esas especies. Mantenga esta lista VACÍA a menos que SOLO esté interesado en detectar especies específicas.';

  @override
  String get excludedListInfo =>
      'Una vez que se haya resaltado la especie deseada, haga clic en ella y luego haga clic en AÑADIR para excluirla.';

  @override
  String get whitelistInfo =>
      'Una vez que se haya resaltado la especie deseada, haga clic en ella y luego haga clic en AÑADIR para agregarla a la lista blanca. Esta especie será detectada incluso si está por debajo del Umbral de Frecuencia de Ocurrencia de Especies definido en la configuración. Ésta no es una forma recomendada de trabajar: es preferible intentar primero ambos modelos de Ocurrencia de Especies (v1 y v2.4).';

  @override
  String get overnightRange => 'Rango nocturno (cruza medianoche)';

  @override
  String get resetFilters => 'Restablecer filtros';

  @override
  String invalidValueRange(num min, num max) {
    return 'El valor debe estar entre $min y $max';
  }

  @override
  String get speciesListTester => 'Probador de lista de especies';

  @override
  String get previewSpeciesList => 'Vista previa de la lista de especies';

  @override
  String get threshold => 'Umbral:';

  @override
  String get sfThreshHelpExtended =>
      'Este valor es utilizado por el modelo para limitar la lista de especies posibles que intentará detectar... Un umbral de 0.03 significa 3%...';

  @override
  String get sfThreshTesterHint =>
      'Si desea experimentar con este valor de umbral y ver qué especies entran en la lista, puede usar la herramienta de prueba a continuación.';

  @override
  String get sfThreshTesterLegacyHint =>
      'Hague clic en \"Actualizar configuración\" al final de la página para instalar el archivo de etiquetas, luego regrese aquí.';

  @override
  String get appriseConfigHelp =>
      'Las notificaciones de Apprise se pueden configurar y habilitar para más de 90 servicios de notificación. Cada servicio debe estar en su propia línea.\n\n**Ejemplos:**\n- `mailto://<usuario>:<contraseña>@gmail.com`\n- `tgram://<bot_token>/<chat_id>`\n- `discord://<WebhookID>/<WebhookToken>`\n\n[Wiki de información completa](https://github.com/caronc/apprise/wiki)';

  @override
  String get notificationVarsHelp =>
      'Puede usar las siguientes variables en el título y el cuerpo...';

  @override
  String get excludeSpeciesHelp =>
      'Excluir estas especies de las notificaciones.';

  @override
  String get includeSpeciesHelp =>
      'Notificar SOLO para estas especies (nombres comunes separados por comas).';

  @override
  String get serverUrl => 'URL del servidor';

  @override
  String get pleaseEnterUrl => 'Ingrese la URL del servidor';

  @override
  String get serverUnreachable =>
      'Servidor inalcanzable. Verifique la dirección.';

  @override
  String get welcomeToBirdNetPi => 'Bienvenido a BirdNET-Pi';

  @override
  String get enterServerUrlDescription =>
      'Para comenzar, ingrese la URL de su servidor BirdNET-Pi.';

  @override
  String get connect => 'Conectar';

  @override
  String get serverUpdatedSuccessfully => '¡Servidor actualizado con éxito!';

  @override
  String get serverInformation => 'Información del servidor';

  @override
  String get success => 'Éxito';

  @override
  String get noData => 'Sin datos';

  @override
  String get trends => 'Tendencias';

  @override
  String get selectSpeciesToViewTrends =>
      'Seleccione una especie para ver tendencias';

  @override
  String speciesDetailsError(String error) {
    return 'Error de detalles de la especie: $error';
  }

  @override
  String get fromLabel => 'De';

  @override
  String get toLabel => 'A';

  @override
  String get exportMenuLabel => 'Exportar';

  @override
  String get exportDataTitle => 'Exportar datos';

  @override
  String get ebirdExportDesc =>
      'Flujo guiado para enviar listas de verificación.';

  @override
  String get csvExport => 'Exportar a CSV';

  @override
  String get csvExportDesc => 'Datos brutos filtrados por fecha y especie.';

  @override
  String get audioZipExport => 'Exportación de audio diaria';

  @override
  String get audioZipExportDesc => 'Solicite un zip de todas las grabaciones.';

  @override
  String get zipManager => 'Gestor de archivos ZIP';

  @override
  String get zipManagerDesc =>
      'Descargar o eliminar archivos ZIP del servidor.';

  @override
  String get startDate => 'Fecha de inicio';

  @override
  String get endDate => 'Fecha de finalización';

  @override
  String get filterBySpeciesOptional => 'Filtrar por especie (opcional)';

  @override
  String get selectedSpecies => 'Especies seleccionadas';

  @override
  String get emptyIncludeAllSpecies =>
      '* Si está vacío: incluye todas las especies';

  @override
  String get executeExport => 'EJECUTAR EXPORTAR';

  @override
  String get chooseFullDayText =>
      'Elija el día para el que desea exportar grabaciones:';

  @override
  String get requestZipGeneration => 'SOLICITAR GENERACIÓN DE ZIP';

  @override
  String get zipGenerationWarning =>
      '* La operación puede tardar unos minutos. Puede descargar el zip desde la sección \"Administración de Zip\".';

  @override
  String get zipGenerationStarted =>
      'Generación de ZIP iniciada. Estará disponible en la sección Zip Manager.';

  @override
  String get refreshList => 'Actualizar lista';

  @override
  String get downloadZip => 'Descargar';

  @override
  String get filterSpecies => 'Filtrar especies';

  @override
  String get allSpeciesWillBeExported => 'Todas las especies serán exportadas.';

  @override
  String get export => 'Exportar';

  @override
  String get hourlyDistributionDetections =>
      'Distribución horaria (detecciones)';

  @override
  String get dayNightWeatherProfile => 'Perfil día/noche (clima)';

  @override
  String get dailyDetections => 'Detecciones diarias';

  @override
  String get temperatureUnitLabel => 'Temperatura (°C)';

  @override
  String get windSpeedUnitLabel => 'Velocidad del viento (km/h)';

  @override
  String get densityMapSunInfo =>
      'Mapa de densidad (por horas/diario) con salida y puesta del sol';

  @override
  String get externalSheet => 'Hoja externa';

  @override
  String get totalAllTime => 'Total (siempre)';

  @override
  String get detectionsLabel => 'Detecciones';

  @override
  String get maxConfidenceLabel => 'Máxima confianza';

  @override
  String get averageConfidenceLabel => 'Confianza media';

  @override
  String get dayLegend => 'Día ☀️';

  @override
  String get nightLegend => 'Noche 🌙';

  @override
  String get weatherClear => 'Despejado';

  @override
  String get weatherCloudy => 'Nublado';

  @override
  String get weatherFog => 'Niebla';

  @override
  String get weatherRain => 'Lluvia';

  @override
  String get weatherSnow => 'Nieve';

  @override
  String get weatherThunderstorm => 'Tormenta';

  @override
  String get loadingAudioLabel => 'Cargando audio...';

  @override
  String get errorLoadingAudioLabel => 'Error al cargar el audio';

  @override
  String get detectionsTotal => 'Rilevamenti';

  @override
  String get ebirdExportError =>
      'Se produjo un error al solicitar la generación del ZIP.';

  @override
  String get temperature => 'Temperatura';

  @override
  String get wind => 'Viento';

  @override
  String get dateLabel => 'Fecha';

  @override
  String get notAvailable => 'N/D';

  @override
  String get ldfcsStandardTitle => 'Espectrograma de larga duración (estándar)';

  @override
  String get ldfcsIndicesTitle =>
      'Espectrogramma de larga duración (índices acústicos)';

  @override
  String get ldfcsDescription => 'Visualización de las grabaciones de 24 horas';

  @override
  String get weeklyLdfcsStandard => 'LDFCS semanal (Estándar)';

  @override
  String get weeklyLdfcsIndices => 'LDFCS semanal (Índices acústicos)';

  @override
  String get monthlyLdfcsStandard => 'LDFCS mensual (estándar)';

  @override
  String get monthlyLdfcsIndices => 'LDFCS mensual (índices acústicos)';

  @override
  String get dailyInsightsTitle => 'Perspectivas diarias';

  @override
  String get weeklyInsightsTitle => 'Perspectivas semanales';

  @override
  String get monthlyInsightsTitle => 'Perspectivas mensuales';

  @override
  String get hourlyActivityTitle => 'Actividad horaria';

  @override
  String get speciesDiversityTitle => 'Diversidad de especies';

  @override
  String get others => 'Otros';

  @override
  String get detShort => 'DET';

  @override
  String get backupRestore => 'Copia de seguridad y restauración';

  @override
  String get backupRestoreSubtitle =>
      'Administrar copias de seguridad de bases de datos y grabaciones.';

  @override
  String get backup => 'Copia de seguridad';

  @override
  String get restore => 'Restaurar';

  @override
  String get createBackup => 'Crear nueva copia de seguridad';

  @override
  String get generatingBackup => 'Generando copia de seguridad...';

  @override
  String get availableBackups => 'Copias de seguridad disponibles';

  @override
  String get noBackupsAvailable => 'No hay copias de seguridad disponibles';

  @override
  String get backupCompleted => 'Completado';

  @override
  String get downloadBackup => 'Descargar copia de seguridad';

  @override
  String get restoreBackup => 'Restaurar copia de seguridad';

  @override
  String backupSize(String size) {
    return 'Tamaño estimado de la copia de seguridad: $size';
  }

  @override
  String get backupWarning =>
      'Advertencia: La generación de la copia de seguridad puede tardar varios minutos.';

  @override
  String get restoreWarning =>
      'Advertencia: La restauración sobrescribirá los datos actuales y reiniciará los servicios.';

  @override
  String get selectBackupFile =>
      'Seleccionar archivo de copia de seguridad (.tar)';

  @override
  String get restoreStarted =>
      'Restauración iniciada. El sistema se reiniciará pronto.';

  @override
  String get errorRestoring => 'Error durante la restauración.';

  @override
  String get restoreFtpInstructions =>
      'Nota: Para archivos de copia de seguridad grandes, se recomienda subir el archivo manualmente vía FTP/SFTP al directorio /home/[user]/BirdSongs/Restore/restore.tar antes de hacer clic en iniciar.';

  @override
  String get uploadCancel => 'Cancelar subida';

  @override
  String ldfcsImagesAvailable(int count) {
    return '$count imágenes disponibles';
  }

  @override
  String get chartDataNotAvailable => 'Datos del gráfico no disponibles';

  @override
  String errorDeletingBackup(String error) {
    return 'Error al eliminar: $error';
  }

  @override
  String get confirmDeleteBackup =>
      '¿Está seguro de que desea eliminar esta copia de seguridad?';

  @override
  String get selectValidTarFile =>
      'Por favor, seleccione un archivo .tar válido';

  @override
  String get uploadCancelled => 'Carga cancelada';

  @override
  String errorUploadingBackup(String error) {
    return 'Error durante la carga: $error';
  }

  @override
  String get validationContent => 'Contenido de validación:';

  @override
  String get startRestore => 'INICIAR RESTAURACIÓN';

  @override
  String get fullscreenTooltip => 'Pantalla completa';

  @override
  String get deleteArchiveTooltip => 'Eliminar archivo';

  @override
  String get gain => 'Ganancia';

  @override
  String get delayLabel => 'Retraso';

  @override
  String get downloadError => 'Error de descarga';

  @override
  String get startingRestore => 'Iniciando restauración...';

  @override
  String get geomodelV3Info =>
      'Utiliza BirdNET+ Geomodel V3.0 para filtrar especies por ubicación y semana';

  @override
  String get v3ExtraClassesTitle => 'Clases adicionales (BirdNET+ V3.0)';

  @override
  String get v3ExtraClassesSubtitle =>
      'Las aves (Aves) siempre están activadas. Selecciona otras clases sonoras para detectar:';

  @override
  String get taxonAmphibia => 'Anfibios';

  @override
  String get taxonInsecta => 'Insectos';

  @override
  String get taxonMammalia => 'Mamíferos';

  @override
  String get taxonReptilia => 'Reptiles';

  @override
  String get taxonActinopterygii => 'Peces';

  @override
  String get taxonArachnida => 'Arácnidos';

  @override
  String get taxonAnthropogenic => 'Sonidos antropogénicos';

  @override
  String get taxonGeophony => 'Geofonía (Fuego)';

  @override
  String get taxonMusic => 'Música';

  @override
  String get v3ChunkDuration => 'Duración del fragmento (segundos)';

  @override
  String get v3ChunkDurationHelp =>
      'Duración de la ventana de audio analizada por BirdNET+ V3.0. 3s ofrece mayor resolución temporal; 5s reduce el uso de CPU en ~40% en grabaciones de 15s (menos fragmentos por archivo).';

  @override
  String get v3Threads => 'Hilos de CPU';

  @override
  String get v3ThreadsHelp =>
      'Número de hilos de CPU usados por el intérprete TFLite de BirdNET+ V3.0. En Raspberry Pi 4, 2 hilos (o 1 para mínima carga y temperatura) ofrecen la mejor eficiencia sin saturar los 4 núcleos.';

  @override
  String get wpVocalizationEnabled =>
      'Etiquetado de vocalizaciones WP (Canto / Reclamo en vuelo / Reclamo)';

  @override
  String get wpVocalizationEnabledSubtitle =>
      'Usa el modelo ONNX del Paleártico Occidental sobre los embeddings de BirdNET+ V3.0 para etiquetar detecciones como Canto, Reclamo en vuelo o Reclamo sin alterar los totales por especie.';

  @override
  String get wpVocMinConf => 'Confianza mín. de vocalización [0.35 - 0.95]';

  @override
  String get wpVocMinConfHelp =>
      'Probabilidad mínima requerida para asignar una etiqueta de vocalización (Canto, Reclamo en vuelo, Reclamo). Por debajo de este umbral se guarda sin etiqueta (recomendado: 0.65).';

  @override
  String get vocalizationSong => 'Canto';

  @override
  String get vocalizationFlightCall => 'Reclamo en vuelo';

  @override
  String get vocalizationCall => 'Reclamo';

  @override
  String get vocalizationAll => 'Todas';

  @override
  String get vocalizationUnclassified => 'Sin clasificar';

  @override
  String get vocalizationsInPeriod => 'Vocalizaciones en el periodo';

  @override
  String get timelineTotal => 'Total';

  @override
  String get timelineByVocalization => 'Por vocalización';

  @override
  String get geoFilterEnabled => 'Filtro geográfico y estacional (Geomodel)';

  @override
  String get geoFilterEnabledSubtitle =>
      'Filtra las detecciones según tus coordenadas y la semana del año. Desactívalo para omitir el geomodelo manteniendo las coordenadas reales para el clima, amanecer/atardecer y exportaciones.';
}
