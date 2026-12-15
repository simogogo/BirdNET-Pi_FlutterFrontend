import 'dart:convert';
import 'package:cross_file/cross_file.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';
import '../models/detection.dart';
import '../models/species_detail.dart';

class MediaNotFoundException implements Exception {
  final String message;
  MediaNotFoundException(this.message);
  @override
  String toString() => message;
}

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: ApiConfig.connectTimeout,
      receiveTimeout: ApiConfig.receiveTimeout,
      headers: {'Accept': 'application/json'},
    ),
  );

  ApiService() {
    // Interceptor per aggiungere Basic Auth a ogni richiesta
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          try {
            final prefs = await SharedPreferences.getInstance();
            final username = prefs.getString('auth_username');
            var password = prefs.getString('auth_password');
            password ??= "";
            if (username != null && username.isNotEmpty) {
              final credentials = base64Encode(
                utf8.encode('$username:$password'),
              );
              options.headers['Authorization'] = 'Basic $credentials';
            }
          } catch (_) {
            // Se non riesce a leggere le credenziali, procede senza auth
          }
          handler.next(options);
        },
      ),
    );
  }

  // ═══════════════════════════════════════
  //  Connessione
  // ═══════════════════════════════════════

  /// Testa la connessione al server BirdNET-Pi
  Future<bool> testConnection(String serverUrl) async {
    try {
      final response = await _dio.get('$serverUrl/api/v2/ping');
      return response.statusCode == 200 && response.data?['success'] == true;
    } catch (e) {
      return false;
    }
  }

  // ═══════════════════════════════════════
  //  Overview
  // ═══════════════════════════════════════

  /// Recupera le statistiche panoramiche
  Future<Map<String, dynamic>> getOverview() async {
    final response = await _dio.get(ApiConfig.overview);
    return response.data['data'];
  }

  // ═══════════════════════════════════════
  //  Detections
  // ═══════════════════════════════════════

  /// Recupera le detection per una data specifica
  Future<List<Detection>> getDetections({
    required String date,
    String? species,
    String? hour,
    double? minConfidence,
    int? limit,
    int? offset,
  }) async {
    try {
      final url = ApiConfig.detections(
        date: date,
        species: species,
        hour: hour,
        minConfidence: minConfidence,
        limit: limit,
        offset: offset,
      );
      final response = await _dio.get(url);
      final data = response.data['data'];
      if (data == null || data['detections'] == null) return [];
      final rawDets = data['detections'];
      final List dets = rawDets is List ? rawDets : [];
      return dets.map((d) => Detection.fromJson(d)).toList();
    } catch (e) {
      return [];
    }
  }

  /// Recupera il riepilogo completo per data (tutte le specie e ore, senza limite 1500)
  Future<Map<String, dynamic>> getDetectionsSummary({
    required String date,
    double? minConfidence,
  }) async {
    final url = ApiConfig.detectionsSummary(
      date: date,
      minConfidence: minConfidence,
    );
    final response = await _dio.get(url);
    return Map<String, dynamic>.from(response.data['data'] ?? {});
  }

  /// Recupera le detection di oggi (scorciatoia)
  Future<List<Detection>> getTodayDetections({int? limit}) async {
    return getDetections(
      date: DateTime.now().toIso8601String().substring(0, 10),
      limit: limit,
    );
  }

  /// Recupera gli ultimi rilevamenti in assoluto (indipendenti dalla data)
  Future<List<Detection>> getRecentDetections({int? limit}) async {
    try {
      final url = ApiConfig.detections(
        limit: limit,
      ).replaceFirst('/detections', '/detections/recent');
      final response = await _dio.get(url);
      final data = response.data['data'];
      if (data == null || data['detections'] == null) return [];
      final List dets = data['detections'];
      return dets.map((d) => Detection.fromJson(d)).toList();
    } catch (e) {
      return [];
    }
  }

  /// Recupera le detection per data raggruppate per ora (eBird format - una per specie high confidence)
  Future<Map<String, List<Detection>>> getEbirdDetections(String date) async {
    try {
      final response = await _dio.get(ApiConfig.ebirdDetections(date));

      if (response.data['success'] == true) {
        final rawByHour = response.data['data']['detectionsByHour'];
        final Map<String, dynamic> byHour;
        if (rawByHour is Map) {
          byHour = Map<String, dynamic>.from(rawByHour);
        } else {
          byHour = {};
        }

        final Map<String, List<Detection>> result = {};
        byHour.forEach((hour, detections) {
          if (detections is List) {
            result[hour] = detections
                .map((d) => Detection.fromJson(d))
                .toList();
          }
        });
        return result;
      }
      return {};
    } catch (e) {
      return {};
    }
  }

  // ═══════════════════════════════════════
  //  Species
  // ═══════════════════════════════════════

  /// Recupera lista specie con aggregati
  Future<List<Map<String, dynamic>>> getSpeciesList({
    String sort = 'occurrences',
    String? date,
  }) async {
    final url = ApiConfig.speciesListSorted(sort: sort, date: date);
    final response = await _dio.get(url);
    return List<Map<String, dynamic>>.from(
      response.data['data']['species'] ?? [],
    );
  }

  /// Recupera lista specie per periodo con filtri date/time
  Future<List<Map<String, dynamic>>> getSpeciesByPeriod({
    String? fromDate,
    String? toDate,
    String? fromTime,
    String? toTime,
    String? vocalization,
    String sort = 'occurrences',
  }) async {
    final url = ApiConfig.speciesByPeriod(
      fromDate: fromDate,
      toDate: toDate,
      fromTime: fromTime,
      toTime: toTime,
      vocalization: vocalization,
      sort: sort,
    );
    final response = await _dio.get(url);
    return List<Map<String, dynamic>>.from(
      response.data['data']['species'] ?? [],
    );
  }

  /// Recupera dettaglio specie (info + best detection + trend + image)
  Future<SpeciesDetail> getSpeciesDetail(String sciName) async {
    final response = await _dio.get(ApiConfig.speciesDetail(sciName));
    return SpeciesDetail.fromJson(response.data['data']);
  }

  // ═══════════════════════════════════════
  //  Recordings
  // ═══════════════════════════════════════

  Future<bool> requestEbirdAsyncZip(
    String date,
    List<Map<String, String>> files,
  ) async {
    try {
      final response = await _dio.post(
        ApiConfig.ebirdExport,
        data: {'date': date, 'files': files},
        options: Options(contentType: 'application/json'),
      );
      return response.data['success'] == true;
    } on DioException catch (e) {
      if (e.response?.data != null && e.response?.data['error'] != null) {
        throw Exception(e.response!.data['error']);
      }
      return false;
    }
  }

  /// Richiede la generazione asincrona di uno zip dal server
  Future<bool> requestAsyncZip(String date) async {
    try {
      final response = await _dio.post(
        ApiConfig.exportZip,
        data: {'date': date},
        options: Options(contentType: 'application/json'),
      );
      return response.data['success'] == true;
    } on DioException catch (e) {
      if (e.response?.data != null && e.response?.data['error'] != null) {
        throw Exception(e.response!.data['error']);
      }
      return false;
    }
  }

  /// Recupera l'elenco degli zip disponibili sul server
  Future<List<Map<String, dynamic>>> getAvailableZips() async {
    try {
      final response = await _dio.get(ApiConfig.exportZip);
      if (response.data['success'] == true) {
        return List<Map<String, dynamic>>.from(response.data['data']['zips'] ?? []);
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  /// Elimina uno zip dal server
  Future<bool> deleteZip(String filename) async {
    try {
      final response = await _dio.delete(
        ApiConfig.exportZip,
        data: {'filename': filename},
        options: Options(contentType: 'application/json'),
      );
      return response.data['success'] == true;
    } catch (e) {
      return false;
    }
  }

  /// Recupera registrazioni per data/specie
  Future<List<Map<String, dynamic>>> getRecordings({
    String? date,
    String? fromDate,
    String? toDate,
    String? fromTime,
    String? toTime,
    String? species,
    String? vocalization,
    String sort = 'date',
    int? limit,
  }) async {
    final url = ApiConfig.recordings(
      date: date,
      fromDate: fromDate,
      toDate: toDate,
      fromTime: fromTime,
      toTime: toTime,
      species: species,
      vocalization: vocalization,
      sort: sort,
      limit: limit,
    );
    final response = await _dio.get(url);
    return List<Map<String, dynamic>>.from(
      response.data['data']['recordings'] ?? [],
    );
  }

  /// Cancella una registrazione
  Future<bool> deleteRecording(
    String fileName, {
    String? sciName,
    String? date,
    String? time,
  }) async {
    try {
      final response = await _dio.delete(
        ApiConfig.recordingDelete(
          fileName,
          sciName: sciName,
          date: date,
          time: time,
        ),
      );
      return response.data['success'] == true;
    } catch (e) {
      return false;
    }
  }

  /// Cambia identificazione di una registrazione
  Future<bool> changeRecordingId(
    String fileName,
    String newName, {
    String? sciName,
    String? date,
    String? time,
  }) async {
    try {
      final response = await _dio.put(
        ApiConfig.recordingChangeId(
          fileName,
          sciName: sciName,
          date: date,
          time: time,
        ),
        data: {'new_name': newName},
      );
      return response.data['success'] == true;
    } catch (e) {
      return false;
    }
  }

  /// Toggle protezione file
  Future<bool> toggleFileLock(String fileName, bool lock) async {
    try {
      final response = await _dio.put(
        ApiConfig.recordingLock(fileName),
        data: {'locked': lock},
      );
      return response.data['success'] == true;
    } catch (e) {
      return false;
    }
  }

  // ═══════════════════════════════════════
  //  Charts
  // ═══════════════════════════════════════

  /// Recupera dati grafici giornalieri
  Future<Map<String, dynamic>> getDailyChartData(String date) async {
    final response = await _dio.get(ApiConfig.dailyChart(date));
    return response.data['data'];
  }

  /// Recupera date disponibili con conteggio
  Future<List<Map<String, dynamic>>> getChartDates() async {
    final response = await _dio.get(ApiConfig.chartDates);
    return List<Map<String, dynamic>>.from(
      response.data['data']['dates'] ?? [],
    );
  }

  /// URL immagine grafico
  String getDailyChartUrl(String date) =>
      ApiConfig.chartImage('Combo-$date.png');
  String getDailyChart2Url(String date) =>
      ApiConfig.chartImage('Combo2-$date.png');

  /// URL immagine LDFCS Standard
  String getLdfcsStandardUrl(String date) =>
      ApiConfig.chartImage('daily_standard_$date.png');

  /// URL immagine LDFCS Indici
  String getLdfcsIndicesUrl(String date) =>
      ApiConfig.chartImage('daily_indices_$date.png');



  // ═══════════════════════════════════════
  //  Daily / Weekly / Monthly Report
  // ═══════════════════════════════════════


  /// Recupera il report giornaliero strutturato
  Future<Map<String, dynamic>> getDailyReport({String? date}) async {
    final response = await _dio.get(ApiConfig.dailyReport(date: date));
    return response.data['data'];
  }

  /// Recupera il report settimanale strutturato
  Future<Map<String, dynamic>> getWeeklyReport({String? date}) async {
    final response = await _dio.get(ApiConfig.weeklyReport(date: date));
    return response.data['data'];
  }

  /// Recupera il report mensile strutturato
  Future<Map<String, dynamic>> getMonthlyReport({String? date}) async {
    final response = await _dio.get(ApiConfig.monthlyReport(date: date));
    return response.data['data'];
  }

  // ═══════════════════════════════════════
  //  Configurazione
  // ═══════════════════════════════════════

  // ─── CONFIG ────────────────────────────────────────────────────────────────

  Future<Map<String, dynamic>> getRecordingLength() async {
    final response = await _dio.get(ApiConfig.recordinglengthLocationConfig);
    return response.data['data'] as Map<String, dynamic>;
  }

  /// Recupera la lingua del database dal server (no auth)
  Future<String> getDatabaseLang() async {
    try {
      final response = await _dio.get(ApiConfig.databaseLang);
      return (response.data['data']['DATABASE_LANG'] as String?) ?? 'en';
    } catch (e) {
      return 'en'; // fallback
    }
  }

  /// Recupera le label attive (modello + lingua) dal server (no auth)
  Future<List<String>> getLabels() async {
    final response = await _dio.get(ApiConfig.labels);
    final raw = response.data['data']?['labels'];
    if (raw is List) {
      return raw.map((e) => e.toString()).where((e) => e.isNotEmpty).toList();
    }
    return [];
  }

  /// Recupera la configurazione corrente
  Future<Map<String, dynamic>> getConfig() async {
    final response = await _dio.get(ApiConfig.config);
    return response.data['data'];
  }

  /// Recupera un'anteprima della lista specie filtrata per soglia
  Future<String> getSpeciesTesterPreview(double threshold) async {
    final response = await _dio.get(ApiConfig.speciesTester(threshold));
    return response.data['data']['output'] as String;
  }

  /// Aggiorna la configurazione
  Future<bool> updateConfig(Map<String, dynamic> settings) async {
    try {
      final response = await _dio.put(ApiConfig.config, data: settings);
      return response.data['success'] == true;
    } catch (e) {
      return false;
    }
  }

  /// Recupera la configurazione di localizzazione per eBird esportazione
  Future<Map<String, String>> getLocationConfig() async {
    try {
      final response = await _dio.get(ApiConfig.ebirdLocationConfig);
      return Map<String, String>.from(response.data['data']);
    } catch (e) {
      throw Exception('Errore nel recupero della configurazione: $e');
    }
  }

  // ═══════════════════════════════════════
  //  Services
  // ═══════════════════════════════════════

  /// Recupera lo stato di tutti i servizi
  Future<List<Map<String, dynamic>>> getServices() async {
    final response = await _dio.get(ApiConfig.services);
    return List<Map<String, dynamic>>.from(
      response.data['data']['services'] ?? [],
    );
  }

  /// Esegue un'azione su un servizio (start, stop, restart, enable, disable)
  Future<Map<String, dynamic>> serviceAction(
    String serviceName,
    String action,
  ) async {
    final response = await _dio.post(
      ApiConfig.serviceAction(serviceName),
      data: {'action': action},
    );
    return response.data['data'];
  }

  // ═══════════════════════════════════════
  //  System
  // ═══════════════════════════════════════

  /// Esegue un'azione di sistema (reboot, shutdown, update, clear-data, info)
  Future<Map<String, dynamic>> systemAction(String action) async {
    // Some actions (update, clear-data) spawn long scripts: use an extended
    // timeout on the client so we never abort before the server responds.
    final opts = Options(receiveTimeout: const Duration(seconds: 60));
    final response = await _dio.post(
      ApiConfig.systemAction(action),
      options: opts,
    );
    return response.data['data'] ?? {'message': 'OK'};
  }

  /// Recupera informazioni di sistema
  Future<Map<String, dynamic>> getSystemInfo() async {
    final response = await _dio.get(ApiConfig.systemInfo);
    return response.data['data'];
  }

  /// Recupera l'elenco dei backup disponibili sul server
  Future<List<Map<String, dynamic>>> getAvailableBackups() async {
    try {
      final response = await _dio.get(ApiConfig.backups);
      if (response.data['success'] == true) {
        return List<Map<String, dynamic>>.from(response.data['data']['backups'] ?? []);
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  /// Avvia la generazione di un nuovo backup in background
  Future<bool> createBackup() async {
    try {
      final response = await _dio.post(ApiConfig.backups);
      return response.data['success'] == true;
    } on DioException catch (e) {
      if (e.response?.data != null && e.response?.data['error'] != null) {
        throw Exception(e.response!.data['error']);
      }
      rethrow;
    }
  }

  /// Elimina un backup dal server
  Future<bool> deleteBackup(String filename) async {
    try {
      final response = await _dio.delete(
        ApiConfig.backups,
        data: {'filename': filename},
        options: Options(contentType: 'application/json'),
      );
      return response.data['success'] == true;
    } catch (e) {
      return false;
    }
  }

  /// URL di un file backup specifico (con credenziali integrate if any)
  Future<String> getBackupFileUrl(String filename) async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('auth_username');
    final password = prefs.getString('auth_password') ?? '';

    // Determiniamo la base url (origin) se siamo su Web, altrimenti usiamo una logica di fallback
    String origin = "";
    try {
      origin = Uri.base.origin;
    } catch (_) {
      // In ambiente non-web Uri.base.origin potrebbe fallire se non gestito
    }

    final relativePath = ApiConfig.backupFile(filename);
    final fullUrl = origin.isEmpty ? relativePath : "$origin$relativePath";
    final backupUri = Uri.parse(fullUrl);

    if (username != null && username.isNotEmpty) {
      final authUri = Uri(
        scheme: backupUri.scheme.isEmpty ? 'http' : backupUri.scheme,
        userInfo:
            '${Uri.encodeComponent(username)}:${Uri.encodeComponent(password)}',
        host: backupUri.host.isEmpty ? Uri.parse(origin).host : backupUri.host,
        port: backupUri.port == 0 ? Uri.parse(origin).port : backupUri.port,
        path: backupUri.path,
      );
      return authUri.toString();
    }
    return fullUrl;
  }

  /// Recupera lo stato attuale del processo di restore
  Future<Map<String, dynamic>> getRestoreStatus() async {
    try {
      final response = await _dio.get(ApiConfig.restoreStatus);
      return response.data['data'] ?? {};
    } catch (_) {
      return {};
    }
  }

  /// Esegue l'upload di un file di restore a pezzi (chunked) per supportare file enormi (fino a 10GB+).
  /// Usa un singolo stream sequenziale per evitare seek ripetuti sul disco.
  Future<Map<String, dynamic>> uploadRestoreFileChunked(
    XFile file, {
    CancelToken? cancelToken,
    Function(double, int, int)? onProgress,
  }) async {
    final totalSize = await file.length();
    const chunkSize = 5 * 1024 * 1024; // Ridotto a 5MB per maggiore stabilità
    final totalChunks = (totalSize / chunkSize).ceil();

    Map<String, dynamic>? lastResult;

    // Iteriamo sui chunk leggendo solo la porzione necessaria dal disco
    for (int chunkIndex = 0; chunkIndex < totalChunks; chunkIndex++) {
      if (cancelToken?.isCancelled == true) {
        throw DioException(
          requestOptions: RequestOptions(path: ApiConfig.restoreUploadChunk),
          type: DioExceptionType.cancel,
        );
      }

      final start = chunkIndex * chunkSize;
      final end = (start + chunkSize > totalSize) ? totalSize : start + chunkSize;

      // Leggiamo solo la finestra [start, end] dal file
      final chunkStream = file.openRead(start, end);
      final chunkBytes = await chunkStream.expand((b) => b).toList();

      lastResult = await _sendChunk(
        chunkBytes: chunkBytes,
        chunkIndex: chunkIndex,
        totalChunks: totalChunks,
        filename: file.name,
        cancelToken: cancelToken,
      );

      if (onProgress != null) {
        onProgress((chunkIndex + 1) / totalChunks, chunkIndex + 1, totalChunks);
      }
    }

    return lastResult ?? {};
  }

  Future<Map<String, dynamic>> _sendChunk({
    required List<int> chunkBytes,
    required int chunkIndex,
    required int totalChunks,
    required String filename,
    CancelToken? cancelToken,
  }) async {
    final formData = FormData.fromMap({
      'chunkIndex': chunkIndex,
      'totalChunks': totalChunks,
      'filename': filename,
      'file': MultipartFile.fromBytes(chunkBytes, filename: filename),
    });

    final response = await _dio.post(
      ApiConfig.restoreUploadChunk,
      data: formData,
      cancelToken: cancelToken,
    );

    return response.data['data'] ?? response.data;
  }

  /// Avvia il processo di restore vero e proprio
  Future<bool> startRestore() async {
    final response = await _dio.post(ApiConfig.restoreStart);
    return response.data['success'] == true;
  }

  /// Elimina il file di restore caricato sul server
  Future<bool> deleteRestoreFile() async {
    final response = await _dio.delete(ApiConfig.restoreDelete);
    return response.data['success'] == true;
  }

  /// Recupera gli ultimi log del processo di restore
  Future<String> getRestoreLogs() async {
    try {
      final response = await _dio.get(ApiConfig.restoreLogs);
      return (response.data['data']['logs'] as String?) ?? "";
    } catch (_) {
      return "";
    }
  }

  // ═══════════════════════════════════════
  //  Species Lists
  // ═══════════════════════════════════════

  /// Recupera lista specie per tipo (included, excluded, whitelist)
  Future<List<String>> getSpeciesListByType(String type) async {
    final response = await _dio.get(ApiConfig.speciesListByType(type));
    return List<String>.from(response.data['data']['species'] ?? []);
  }

  /// Aggiorna lista specie completa
  Future<bool> updateSpeciesList(String type, List<String> species) async {
    try {
      final response = await _dio.put(
        ApiConfig.speciesListByType(type),
        data: {'species': species},
      );
      return response.data['success'] == true;
    } catch (e) {
      return false;
    }
  }

  /// Aggiungi/rimuovi singola specie dalla lista
  Future<bool> modifySpeciesList(
    String type,
    String speciesName,
    String action,
  ) async {
    try {
      final response = await _dio.post(
        ApiConfig.speciesListByType(type),
        data: {'action': action, 'species_name': speciesName},
      );
      return response.data['success'] == true;
    } catch (e) {
      return false;
    }
  }

  // ═══════════════════════════════════════
  //  Image
  // ═══════════════════════════════════════

  /// Recupera immagine di una specie
  Future<Map<String, dynamic>?> getSpeciesImage(String sciName) async {
    try {
      final response = await _dio.get(ApiConfig.image(sciName));
      if (response.data['success'] == true) {
        return response.data['data'];
      }
      return null;
    } catch (e) {
      debugPrint('Error fetching species image for $sciName: $e');
      rethrow; // Rethrow to allow provider retries
    }
  }

  // ═══════════════════════════════════════
  //  Media URLs
  // ═══════════════════════════════════════

  /// URL dell'audio estratto
  String getAudioUrl(String extractedPath) =>
      ApiConfig.extractedAudio(extractedPath);

  /// URL dell'immagine dello spettrogramma
  String getSpectrogramImageUrl(String extractedPath) =>
      ApiConfig.extractedImage(extractedPath);

  /// Scarica i byte di un file audio (utile per creare Blob URL locali su Web)
  Future<Uint8List> downloadAudioBytes(String url) async {
    try {
      final response = await _dio.get(
        url,
        options: Options(responseType: ResponseType.bytes),
      );
      
      final contentType = response.headers.value('content-type') ?? '';
      if (contentType.contains('application/json')) {
        final jsonString = utf8.decode(response.data);
        final jsonResponse = json.decode(jsonString);
        if (jsonResponse['success'] == false) {
          throw MediaNotFoundException(jsonResponse['error'] ?? 'Media non trovato');
        }
      }
      
      return Uint8List.fromList(response.data);
    } on DioException catch (e) {
      if (e.response != null) {
        final contentType = e.response!.headers.value('content-type') ?? '';
        if (contentType.contains('application/json')) {
          final jsonString = utf8.decode(e.response!.data);
          final jsonResponse = json.decode(jsonString);
          if (jsonResponse['success'] == false) {
            throw MediaNotFoundException(jsonResponse['error'] ?? 'Media non trovato');
          }
        }
      }
      rethrow;
    }
  }

  /// URL dello stream audio live con credenziali integrate
  Future<String> getLiveStreamUrl() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('auth_username');
    final password = prefs.getString('auth_password');

    // Recuperiamo rigorosamente l'URL originario da Uri.base.origin
    // proprio come faceva il vecchio codice _buildStreamUrl che funzionava,
    // per non incorporare path imprevisti o porte sbagliate.
    final origin = Uri.base.origin;
    final uri = Uri.parse(origin);

    if (username != null &&
        username.isNotEmpty &&
        password != null &&
        password.isNotEmpty) {
      final authUri = Uri(
        scheme: uri.scheme,
        userInfo:
            '${Uri.encodeComponent(username)}:${Uri.encodeComponent(password)}',
        host: uri.host,
        port: uri.port,
        path: '/stream',
      );
      return authUri.toString();
    }

    return '$origin/stream';
  }

  /// Recupera le rilevationi live JSON dalla directory StreamData in tempo reale
  Future<Map<String, dynamic>> getLiveStreamDetections({
    String? newestFile,
  }) async {
    try {
      final origin = Uri.base.origin;
      final uriStr =
          '$origin/api/v2/stream/detections${newestFile != null ? '?newest_file=$newestFile' : ''}';
      final response = await _dio.get(uriStr);
      if (response.statusCode == 200 && response.data['success'] == true) {
        return response.data['data'] as Map<String, dynamic>;
      }
      return {};
    } catch (_) {
      return {};
    }
  }

  /// Recupera i dati di trend per una specifica specie e intervallo di date
  Future<Map<String, dynamic>> getTrends({
    required String species,
    String? startDate,
    String? endDate,
    String? vocalization,
  }) async {
    final query = StringBuffer();
    if (startDate != null && startDate.isNotEmpty) query.write('start_date=$startDate');
    if (endDate != null && endDate.isNotEmpty) query.write('${query.isNotEmpty ? '&' : ''}end_date=$endDate');
    if (vocalization != null && vocalization.isNotEmpty) {
      query.write('${query.isNotEmpty ? '&' : ''}vocalization=${Uri.encodeQueryComponent(vocalization)}');
    }
    
    final origin = Uri.base.origin;
    final sciNameEncoded = Uri.encodeComponent(species);
    final url = '$origin/api/v2/species/$sciNameEncoded/trends${query.isNotEmpty ? '?$query' : ''}';
    
    final response = await _dio.get(url);
    if (response.data['success'] == true) {
      return response.data['data'] as Map<String, dynamic>;
    }
    throw Exception(response.data['error'] ?? 'Errore nel recupero dei trend');
  }

  // ═══════════════════════════════════════
  //  Logs
  // ═══════════════════════════════════════

  /// Recupera i log di analisi (con supporto ai cursori)
  Future<Map<String, dynamic>> getAnalysisLogs({
    String? cursor,
    int? lines,
  }) async {
    final url = ApiConfig.logs(cursor: cursor, lines: lines);
    final response = await _dio.get(url);
    if (response.data['success'] == true) {
      return response.data['data'];
    }
    throw Exception(response.data['error'] ?? 'Errore nel recupero dei log');
  }
}
