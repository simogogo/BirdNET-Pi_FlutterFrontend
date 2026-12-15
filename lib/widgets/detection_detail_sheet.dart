import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:just_audio/just_audio.dart';
import 'package:universal_html/html.dart' as html;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import '../config/theme.dart';
import '../services/api_service.dart';
import '../providers/auth_provider.dart';
import '../providers/species_labels_provider.dart';
import '../models/detection.dart';
import '../providers/detections_provider.dart';
import 'confidence_badge.dart';
import 'vocalization_badge.dart';

/// Pannello dettaglio detection riutilizzabile.
/// Mostra spettrogramma, player audio e azioni (elimina, cambia ID, proteggi, scarica).
class DetectionDetailSheet extends ConsumerStatefulWidget {
  final dynamic detection;
  final String audioUrl;
  final String spectrogramUrl;
  final ApiService apiService;
  final VoidCallback? onDeleted;
  final VoidCallback? onChanged;

  const DetectionDetailSheet({
    super.key,
    required this.detection,
    required this.audioUrl,
    required this.spectrogramUrl,
    required this.apiService,
    this.onDeleted,
    this.onChanged,
  });

  @override
  ConsumerState<DetectionDetailSheet> createState() =>
      _DetectionDetailSheetState();
}

class _DetectionDetailSheetState extends ConsumerState<DetectionDetailSheet> {
  late final AudioPlayer _player;
  bool _isLoading = false;
  bool _isLocked = false;
  bool _mediaMissing = false;
  bool _spectrogramMissing = false;
  String? _error;
  double? _dragValue;
  String? _blobUrl;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();

    // Reset to start on completion for smoother seekbar experience
    _player.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        if (kIsWeb) {
          _player.stop(); // MacOS/iOS Safari workaround
        } else {
          _player.pause().then((_) => _player.seek(Duration.zero));
        }
        if (mounted) setState(() {});
      }
    });

    if (widget.detection is Detection) {
      _isLocked = (widget.detection as Detection).isLocked;
    } else if (widget.detection is Map) {
      _isLocked = widget.detection['is_locked'] == true;
    }
    _initAudio();
  }

  Future<void> _initAudio() async {
    try {
      setState(() {
        _isLoading = true;
        _mediaMissing = false;
      });

      if (_blobUrl != null) {
        await _player.setAudioSource(
          AudioSource.uri(Uri.parse(_blobUrl!)),
          preload: true,
        );
        if (mounted) setState(() => _isLoading = false);
        return;
      }

      // Scarichiamo l'audio come byte e creiamo un Blob URL locale.
      // Questo permette il seek istantaneo su Web anche senza Range Requests sul server,
      // dato che il file è interamente caricato in memoria dal browser.
      final api = ref.read(apiServiceProvider);
      final bytes = await api.downloadAudioBytes(widget.audioUrl);

      // Determiniamo il mime type dall'estensione
      String mime = 'audio/wav';
      if (widget.audioUrl.toLowerCase().endsWith('.mp3')) mime = 'audio/mpeg';
      if (widget.audioUrl.toLowerCase().endsWith('.flac')) mime = 'audio/flac';

      final blob = html.Blob([bytes], mime);
      _blobUrl = html.Url.createObjectUrlFromBlob(blob);

      await _player.setAudioSource(
        AudioSource.uri(Uri.parse(_blobUrl!)),
        preload: true,
      );
    } catch (e) {
      if (mounted) {
        if (e is MediaNotFoundException) {
          setState(() {
            _mediaMissing = true;
            _error = null;
          });
        } else {
          setState(() => _error = e.toString());
        }
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    _player.dispose();
    if (_blobUrl != null) {
      html.Url.revokeObjectUrl(_blobUrl!);
    }
    super.dispose();
  }

  Future<void> _playPause() async {
    try {
      if (_player.playing) {
        await _player.pause();
      } else {
        if (_player.processingState == ProcessingState.idle) {
          await _initAudio();
        } else if (_player.processingState == ProcessingState.completed) {
          await _player.seek(Duration.zero);
        }
        if (_error == null) {
          if (mounted) setState(() => _dragValue = null);
          await _player.play();
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _error = e.toString());
      }
    }
  }

  Future<void> _stop() async {
    await _player.pause();
    await _player.seek(Duration.zero);
    setState(() {
      _dragValue = null;
    });
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  // ─── Action: Elimina ─────────────────────────────────────
  Future<void> _deleteRecording() async {
    final authState = ref.read(authProvider);
    final l10n = AppLocalizations.of(context)!;

    if (!authState.isAuthenticated) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.loginRequired),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final detection = widget.detection;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(l10n.deleteRecording),
        content: Text(
          l10n.deleteRecordingConfirmation(
            detection.commonName,
            detection.date,
            detection.time,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final success = await widget.apiService.deleteRecording(
      detection.fileName,
      sciName: detection.scientificName,
      date: detection.date,
      time: detection.time,
    );
    if (!mounted) return;

    if (success) {
      Navigator.pop(context);
      widget.onDeleted?.call();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.deleteRecording),
          backgroundColor: AppColors.success,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.errorOccurred),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  // ─── Action: Cambia ID ───────────────────────────────────
  Future<void> _changeId() async {
    final authState = ref.read(authProvider);
    final l10n = AppLocalizations.of(context)!;

    if (!authState.isAuthenticated) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.loginRequired),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final detection = widget.detection;

    // Carica la lista di specie dal server (modello + lingua attivi) con fallback locale
    List<String> labels = [];
    try {
      labels = await ref.read(speciesLabelsProvider.future);
    } catch (e) {
      debugPrint('Errore caricamento labels: $e');
    }

    if (!mounted) return;

    final newName = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => _SpeciesSearchSheet(
        labels: labels,
        currentName: detection.commonName,
      ),
    );

    if (newName == null || newName.isEmpty || newName == detection.commonName) {
      return;
    }
    if (!mounted) return;

    final success = await widget.apiService.changeRecordingId(
      detection.fileName,
      newName,
      sciName: detection.scientificName,
      date: detection.date,
      time: detection.time,
    );
    if (!mounted) return;

    if (success) {
      Navigator.pop(context);
      widget.onChanged?.call();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${l10n.changeId}: ${_formatLabel(newName)}'),
          backgroundColor: AppColors.success,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.errorOccurred),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  String _formatLabel(String rawName) {
    if (rawName.contains('_')) {
      final parts = rawName.split('_');
      if (parts.length >= 2) {
        return '${parts.sublist(1).join('_')} (${parts[0]})';
      }
    }
    return rawName;
  }

  // ─── Action: Proteggi / Sblocca ──────────────────────────
  Future<void> _toggleProtect() async {
    final authState = ref.read(authProvider);
    final l10n = AppLocalizations.of(context)!;

    if (!authState.isAuthenticated) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.loginRequired),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final detection = widget.detection;
    final newLock = !_isLocked;

    final success = await widget.apiService.toggleFileLock(
      detection.fileName,
      newLock,
    );
    if (!mounted) return;

    if (success) {
      setState(() => _isLocked = newLock);

      // Aggiorna lo stato in memoria nel provider se possibile
      final fileName = (detection is Detection)
          ? detection.fileName
          : (detection is Map ? detection['File_Name'] : null);

      if (fileName != null) {
        ref
            .read(todayDetectionsProvider.notifier)
            .updateLockStatus(fileName, newLock);
      }
      if (widget.onChanged != null) {
        widget.onChanged!();
      } else {
        invalidateRecordings(ref);
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(newLock ? l10n.protect : l10n.unprotect),
          backgroundColor: AppColors.success,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.errorOccurred),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  // ─── Action: Scarica ─────────────────────────────────────
  Future<void> _downloadRecording() async {
    final l10n = AppLocalizations.of(context)!;
    final detection = widget.detection;

    try {
      // Usa un anchor element con attributo download per scaricare il file
      final fileName = detection.fileName;
      html.AnchorElement(href: widget.audioUrl)
        ..setAttribute('download', fileName)
        ..click();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.cannotDownloadFile),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final detection = widget.detection;
    final l10n = AppLocalizations.of(context)!;

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      maxChildSize: 0.92,
      minChildSize: 0.5,
      expand: false,
      builder: (_, controller) => ListView(
        controller: controller,
        padding: EdgeInsets.all(20),
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.divider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Species name
          Text(
            detection.commonName,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            detection.scientificName,
            style: TextStyle(
              fontStyle: FontStyle.italic,
              color: AppColors.textSecondary,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),

          // Confidence + vocalization + date/time
          Builder(
            builder: (context) {
              String? voc;
              double? vocConf;
              if (detection is Detection) {
                voc = detection.vocalization;
                vocConf = detection.vocConfidence;
              } else if (detection is Map) {
                final rawVoc =
                    (detection['vocalization'] ?? detection['Vocalization'])
                        ?.toString()
                        .trim();
                voc = (rawVoc != null && rawVoc.isNotEmpty) ? rawVoc : null;
                final rawConf =
                    detection['voc_confidence'] ?? detection['Voc_Confidence'];
                if (rawConf is num) {
                  vocConf = rawConf.toDouble();
                } else if (rawConf is String) {
                  vocConf = double.tryParse(rawConf);
                }
              }

              return Wrap(
                spacing: 10,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  ConfidenceBadge(confidence: detection.confidence),
                  if (voc != null)
                    VocalizationBadge(
                      vocalization: voc,
                      vocConfidence: vocConf,
                      showConfidence: true,
                    ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 14,
                        color: AppColors.textHint,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        detection.date,
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 14,
                        color: AppColors.textHint,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        detection.time,
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 20),

          if (!_spectrogramMissing) ...[
            // Spectrogram
            GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  PageRouteBuilder(
                    opaque: false,
                    barrierColor: Colors.black.withOpacity(0.9),
                    pageBuilder: (context, _, _) => _FullScreenImageOverlay(
                      imageUrl: widget.spectrogramUrl,
                      tag: 'spectrogram_${widget.spectrogramUrl}',
                    ),
                  ),
                );
              },
              child: Hero(
                tag: 'spectrogram_${widget.spectrogramUrl}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    color: AppColors.cardElevated,
                    child: AspectRatio(
                      aspectRatio: 944.0 / 591.0,
                      child: CachedNetworkImage(
                        imageUrl: widget.spectrogramUrl,
                        width: double.infinity,
                        fit: BoxFit.contain,
                        errorWidget: (context, url, error) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            if (mounted && !_spectrogramMissing) {
                              setState(() {
                                _spectrogramMissing = true;
                              });
                            }
                          });
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],

          // ═══ Action Buttons ═══════════════════════════════
          Container(
            padding: EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.primaryLight.withOpacity(0.12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ActionButton(
                  icon: Icons.delete_outline,
                  label: l10n.delete,
                  color: AppColors.error,
                  onTap: _deleteRecording,
                ),
                _ActionButton(
                  icon: Icons.swap_horiz,
                  label: l10n.changeId,
                  color: AppColors.primaryLight,
                  onTap: _changeId,
                ),
                _ActionButton(
                  icon: _isLocked ? Icons.lock : Icons.lock_open,
                  label: _isLocked ? l10n.unprotect : l10n.protect,
                  color: _isLocked ? AppColors.accent : AppColors.textSecondary,
                  onTap: _toggleProtect,
                ),
                _ActionButton(
                  icon: Icons.download,
                  label: l10n.download,
                  color: AppColors.primaryLight,
                  onTap: _downloadRecording,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (!_mediaMissing) ...[
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.primaryLight.withOpacity(0.15),
                ),
              ),
              child: Column(
                children: [
                  // File info row
                  Row(
                    children: [
                      Icon(Icons.audio_file, color: AppColors.primaryLight),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.audioFile,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              detection.fileName,
                              style: TextStyle(
                                fontSize: 11,
                                color: AppColors.textHint,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Progress bar
                  StreamBuilder<Duration>(
                    stream: _player.positionStream,
                    initialData: _player.position,
                    builder: (context, posSnap) {
                      final position = posSnap.data ?? _player.position;
                      final duration = _player.duration ?? Duration.zero;
                      final isIdle =
                          _player.processingState == ProcessingState.idle;
                      final progress = (kIsWeb && isIdle)
                          ? 0.0
                          : (duration.inMilliseconds > 0
                                ? position.inMilliseconds /
                                      duration.inMilliseconds
                                : 0.0);

                      return Column(
                        children: [
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: AppColors.primaryLight,
                              inactiveTrackColor: AppColors.primaryLight
                                  .withOpacity(0.2),
                              thumbColor: AppColors.primaryLight,
                              thumbShape: const RoundSliderThumbShape(
                                enabledThumbRadius: 6,
                              ),
                              trackHeight: 3,
                              overlayShape: const RoundSliderOverlayShape(
                                overlayRadius: 14,
                              ),
                            ),
                            child: Slider(
                              value: (_dragValue ?? progress).clamp(0.0, 1.0),
                              onChanged: duration.inMilliseconds > 0
                                  ? (v) {
                                      setState(() {
                                        _dragValue = v;
                                      });
                                    }
                                  : null,
                              onChangeEnd: duration.inMilliseconds > 0
                                  ? (v) async {
                                      final target = Duration(
                                        milliseconds:
                                            (v * duration.inMilliseconds)
                                                .toInt(),
                                      );
                                      await _player.seek(target);

                                      // Polling per attendere che la posizione si sincronizzi (max 500ms)
                                      for (int i = 0; i < 5; i++) {
                                        await Future.delayed(
                                          const Duration(milliseconds: 100),
                                        );
                                        if ((_player.position - target).abs() <
                                            const Duration(milliseconds: 200)) {
                                          break;
                                        }
                                      }

                                      if (mounted) {
                                        setState(() {
                                          if (_player.playing) {
                                            _dragValue = null;
                                          }
                                        });
                                      }
                                    }
                                  : null,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  _formatDuration(position),
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: AppColors.textHint,
                                  ),
                                ),
                                Text(
                                  _formatDuration(duration),
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: AppColors.textHint,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 8),

                  // Playback controls
                  if (_error != null)
                    Padding(
                      padding: EdgeInsets.only(bottom: 8),
                      child: Text(
                        _error!,
                        style: TextStyle(color: AppColors.error, fontSize: 11),
                        textAlign: TextAlign.center,
                      ),
                    ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Stop
                      IconButton(
                        icon: Icon(Icons.stop_rounded),
                        color: AppColors.textSecondary,
                        iconSize: 32,
                        onPressed: _stop,
                      ),
                      const SizedBox(width: 16),
                      // Play/Pause
                      StreamBuilder<PlayerState>(
                        stream: _player.playerStateStream,
                        builder: (context, snapshot) {
                          final playerState = snapshot.data;
                          final playing = playerState?.playing ?? false;

                          if (_isLoading) {
                            return Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.primaryLight.withOpacity(0.15),
                              ),
                              child: Center(
                                child: SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    color: AppColors.primaryLight,
                                    strokeWidth: 2,
                                  ),
                                ),
                              ),
                            );
                          }

                          return Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [
                                  AppColors.primary,
                                  AppColors.primaryLight,
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primaryLight.withOpacity(0.3),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: IconButton(
                              icon: Icon(
                                playing
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                              ),
                              color: Colors.white,
                              iconSize: 32,
                              onPressed: _playPause,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// Pulsante azione compatto
// ═══════════════════════════════════════════════════════════

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// Overlay per immagine a tutto schermo con Zoom
// ═══════════════════════════════════════════════════════════

class _FullScreenImageOverlay extends StatelessWidget {
  final String imageUrl;
  final String tag;

  const _FullScreenImageOverlay({required this.imageUrl, required this.tag});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // Area interattiva per zoom e pan
          SizedBox.expand(
            child: InteractiveViewer(
              minScale: 0.5,
              maxScale: 5.0,
              child: Hero(
                tag: tag,
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.contain,
                  placeholder: (context, url) =>
                      const Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.error, color: Colors.white),
                ),
              ),
            ),
          ), // Pulsante di chiusura
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            right: 20,
            child: SafeArea(
              child: CircleAvatar(
                backgroundColor: Colors.black.withOpacity(0.5),
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpeciesSearchSheet extends StatefulWidget {
  final List<String> labels;
  final String currentName;

  const _SpeciesSearchSheet({required this.labels, required this.currentName});

  @override
  State<_SpeciesSearchSheet> createState() => _SpeciesSearchSheetState();
}

class _SpeciesSearchSheetState extends State<_SpeciesSearchSheet> {
  final _controller = TextEditingController();
  List<String> _filtered = [];

  @override
  void initState() {
    super.initState();
    _filtered = [];
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _filter(String query) {
    final lowerQuery = query.trim().toLowerCase();
    setState(() {
      if (lowerQuery.isEmpty) {
        _filtered = [];
      } else {
        _filtered = widget.labels
            .where((label) => label.toLowerCase().contains(lowerQuery))
            .take(150)
            .toList();
      }
    });
  }

  String _formatLabel(String rawName) {
    if (rawName.contains('_')) {
      final parts = rawName.split('_');
      if (parts.length >= 2) {
        final latin = parts[0];
        final common = parts.sublist(1).join(' ');
        return '$common ($latin)';
      }
    }
    return rawName;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.7,
        child: Column(
          children: [
            // Handle
            SizedBox(height: 12),
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.divider,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Title
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Icon(Icons.swap_horiz, color: AppColors.primaryLight),
                  const SizedBox(width: 12),
                  Text(
                    l10n.changeId,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Search field
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _controller,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: l10n.searchSpecies,
                  prefixIcon: Icon(Icons.search, color: AppColors.textHint),
                  suffixIcon: _controller.text.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.clear, color: AppColors.textHint),
                          onPressed: () {
                            _controller.clear();
                            _filter('');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: AppColors.card,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: _filter,
              ),
            ),
            SizedBox(height: 8),
            // Results
            Expanded(
              child: _controller.text.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.search,
                            size: 48,
                            color: AppColors.textHint.withOpacity(0.5),
                          ),
                          SizedBox(height: 16),
                          Text(
                            l10n.searchSpecies,
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    )
                  : _filtered.isEmpty
                  ? Center(
                      child: Text(
                        l10n.noSpeciesFound,
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      itemCount: _filtered.length,
                      itemBuilder: (context, index) {
                        final label = _filtered[index];
                        final formatted = _formatLabel(label);
                        final isCurrentSpecies =
                            label.contains(widget.currentName) ||
                            formatted.contains(widget.currentName);

                        return ListTile(
                          dense: true,
                          leading: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: isCurrentSpecies
                                  ? AppColors.primaryLight.withOpacity(0.2)
                                  : AppColors.card,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              isCurrentSpecies
                                  ? Icons.check_circle
                                  : Icons.pets,
                              color: isCurrentSpecies
                                  ? AppColors.primaryLight
                                  : AppColors.textHint,
                              size: 18,
                            ),
                          ),
                          title: Text(
                            formatted,
                            style: TextStyle(
                              fontWeight: isCurrentSpecies
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              fontSize: 14,
                            ),
                          ),
                          onTap: () => Navigator.pop(context, label),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
