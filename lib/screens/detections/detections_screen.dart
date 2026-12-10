import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../l10n/app_localizations.dart';
import '../../config/theme.dart';
import '../../providers/detections_provider.dart';
import '../../services/api_service.dart';
import '../../widgets/app_shell.dart';
import '../../widgets/auth_lock_icon.dart';
import '../../widgets/detection_card.dart';
import '../../widgets/detection_detail_sheet.dart';
import '../../widgets/progressive_loader.dart';
import '../../widgets/section_header.dart';

class DetectionsScreen extends ConsumerStatefulWidget {
  const DetectionsScreen({super.key});

  @override
  ConsumerState<DetectionsScreen> createState() => _DetectionsScreenState();
}

class _DetectionsScreenState extends ConsumerState<DetectionsScreen> {
  String? _filterSpecies;
  double _minConfidence = 0.0;
  static const int _hourPageSize = 30;
  final Map<String, int> _hourVisibleCounts = {};
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    ref.invalidate(todayDetectionsProvider);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final detectionsAsync = ref.watch(todayDetectionsFlatProvider);
    final api = ref.watch(apiServiceProvider);
    final l10n = AppLocalizations.of(context)!;
    final isLoading = detectionsAsync.isLoading || detectionsAsync.isRefreshing;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          // Added leading IconButton
          icon: const Icon(Icons.menu),
          tooltip: l10n.tooltipOpenMenu,
          onPressed: () => AppShell.openDrawer(),
        ),
        title: Text(l10n.todaysDetections),
        actions: [
          const AuthLockIcon(),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterDialog(context),
            tooltip: l10n.filterDetections,
          ),
          IconButton(
            icon: Icon(Icons.refresh),
            tooltip: l10n.tooltipRefreshData,
            onPressed: () {
              setState(() => _hourVisibleCounts.clear());
              ref.invalidate(todayDetectionsProvider);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          TopProgressBar(isLoading: isLoading),
          Expanded(
            child: RefreshIndicator(
              color: AppColors.primaryLight,
              onRefresh: () async {
                setState(() => _hourVisibleCounts.clear());
                ref.invalidate(todayDetectionsProvider);
              },
              child: detectionsAsync.when(
                data: (detections) {
                  var filtered = detections.where((d) {
                    if (_filterSpecies != null && d.commonName != _filterSpecies) {
                      return false;
                    }
                    if (d.confidence < _minConfidence) return false;
                    return true;
                  }).toList();

                  if (filtered.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.search_off, size: 56, color: AppColors.textHint),
                          SizedBox(height: 12),
                          Text(
                            _filterSpecies != null
                                ? l10n.noDetectionsForSpecies
                                : l10n.noDetectionsToday,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 16,
                            ),
                          ),
                          if (_filterSpecies != null)
                            TextButton(
                              onPressed: () => setState(() {
                                _filterSpecies = null;
                                _hourVisibleCounts.clear();
                              }),
                              child: Text(l10n.removeFilter),
                            ),
                        ],
                      ),
                    );
                  }

                  // Group by hour and flatten into uniform virtualized rows so
                  // the vertical scrollbar remains accurate even with many cards.
                  final byHour = <String, List<dynamic>>{};
                  for (final d in filtered) {
                    final hour = d.time.length >= 2 ? d.time.substring(0, 2) : '00';
                    byHour.putIfAbsent(hour, () => []).add(d);
                  }
                  final sortedHours = byHour.keys.toList()
                    ..sort((a, b) => b.compareTo(a));

                  final rowBuilders = <WidgetBuilder>[];
                  for (final hour in sortedHours) {
                    final hourDetections = byHour[hour]!;
                    final visibleCount =
                        _hourVisibleCounts[hour] ?? _hourPageSize;
                    final displayed = hourDetections.length > visibleCount
                        ? hourDetections.sublist(0, visibleCount)
                        : hourDetections;
                    final remaining =
                        hourDetections.length - displayed.length;
                    final nextBatch = remaining > _hourPageSize
                        ? _hourPageSize
                        : remaining;

                    rowBuilders.add(
                      (_) => SectionHeader(
                        title: '$hour:00 - $hour:59',
                        icon: Icons.schedule,
                        trailing: l10n.detectionsCount(hourDetections.length),
                      ),
                    );
                    for (final d in displayed) {
                      rowBuilders.add(
                        (_) => DetectionCard(
                          detection: d,
                          apiService: api,
                          onTap: () => _onDetectionTap(context, d),
                        ),
                      );
                    }
                    if (remaining > 0) {
                      rowBuilders.add(
                        (_) => Center(
                          child: LoadMoreButton(
                            nextBatch: nextBatch,
                            displayedCount: displayed.length,
                            totalCount: hourDetections.length,
                            onPressed: () {
                              setState(() {
                                _hourVisibleCounts[hour] =
                                    visibleCount + _hourPageSize;
                              });
                            },
                          ),
                        ),
                      );
                    }
                  }

                  return ScrollConfiguration(
                    behavior: ScrollConfiguration.of(
                      context,
                    ).copyWith(scrollbars: false),
                    child: Scrollbar(
                      controller: _scrollController,
                      interactive: true,
                      child: ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.only(bottom: 80),
                        itemCount: rowBuilders.length,
                        itemBuilder: (context, index) =>
                            rowBuilders[index](context),
                      ),
                    ),
                  );
                },
                loading: () => CenteredLoadingIndicator(message: l10n.loading),
                error: (e, _) => Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.error_outline, color: AppColors.error, size: 48),
                      SizedBox(height: 12),
                      Text(
                        '${l10n.errorOccurred}: $e',
                        style: TextStyle(color: AppColors.error),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () => ref.invalidate(todayDetectionsProvider),
                        child: Text(l10n.retry),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _onDetectionTap(BuildContext context, detection) {
    final api = ref.watch(apiServiceProvider);
    final audioUrl = api.getAudioUrl(detection.extractedPath);
    final spectrogramUrl = api.getSpectrogramImageUrl(detection.extractedPath);

    showModalBottomSheet(
      context: context,
      useRootNavigator: false,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DetectionDetailSheet(
        detection: detection,
        audioUrl: audioUrl,
        spectrogramUrl: spectrogramUrl,
        apiService: api,
        onDeleted: () => ref.invalidate(todayDetectionsProvider),
        onChanged: () => ref.invalidate(todayDetectionsProvider),
      ),
    );
  }

  void _showFilterDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.filterDetections,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              AppLocalizations.of(context)!.minimumConfidenceThreshold,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            StatefulBuilder(
              builder: (context, setLocalState) => Column(
                children: [
                  Slider(
                    value: _minConfidence,
                    min: 0,
                    max: 1,
                    divisions: 20,
                    label: '${(_minConfidence * 100).toStringAsFixed(0)}%',
                    onChanged: (v) {
                      setLocalState(() => _minConfidence = v);
                    },
                  ),
                  Text(
                    '${(_minConfidence * 100).toStringAsFixed(0)}%',
                    style: TextStyle(
                      color: AppColors.primaryLight,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _filterSpecies = null;
                        _minConfidence = 0;
                        _hourVisibleCounts.clear();
                      });
                      Navigator.pop(ctx);
                    },
                    child: Text(AppLocalizations.of(context)!.reset),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      setState(() {
                        _hourVisibleCounts.clear();
                      });
                      Navigator.pop(ctx);
                    },
                    child: Text(AppLocalizations.of(context)!.apply),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
