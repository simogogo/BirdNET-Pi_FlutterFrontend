import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../l10n/app_localizations.dart';
import '../../config/theme.dart';
import 'species_hourly_heatmap.dart';
import '../../widgets/timeline_chart_widget.dart';
import '../../config/api_config.dart';
import '../../widgets/ldfcs_chart_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../stats/trends_heatmap_widget.dart';
import '../../widgets/weekly_ldfcs_widget.dart';
import '../../widgets/report_insights_widgets.dart';
import '../../widgets/progressive_loader.dart';

enum ReportType { daily, weekly, monthly }

class ReportContentView extends StatefulWidget {
  final Future<Map<String, dynamic>> future;
  final String reportTitle;
  final IconData reportIcon;
  final Function(DragEndDetails) onHorizontalDragEnd;
  final String? fromDate;
  final String? toDate;
  final ReportType reportType;

  const ReportContentView({
    super.key,
    required this.future,
    required this.reportTitle,
    required this.reportIcon,
    required this.onHorizontalDragEnd,
    this.fromDate,
    this.toDate,
    required this.reportType,
  });

  @override
  State<ReportContentView> createState() => _ReportContentViewState();
}

class _ReportContentViewState extends State<ReportContentView> {
  bool _showTemp = false;
  bool _showWind = false;
  late String _cacheBuster;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _cacheBuster = DateTime.now().millisecondsSinceEpoch.toString();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ReportContentView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.future != widget.future) {
      _cacheBuster = DateTime.now().millisecondsSinceEpoch.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onHorizontalDragEnd: widget.onHorizontalDragEnd,
        child: FutureBuilder<Map<String, dynamic>>(
          future: widget.future,
          builder: (context, snapshot) {
            final isWaiting =
                snapshot.connectionState == ConnectionState.waiting;

            if (isWaiting && !snapshot.hasData) {
              return Column(
                children: [
                  const TopProgressBar(isLoading: true),
                  Expanded(
                    child: CenteredLoadingIndicator(message: l10n.loading),
                  ),
                ],
              );
            }

            if (snapshot.hasError && !isWaiting) {
              return Column(
                children: [
                  const TopProgressBar(isLoading: false),
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.error_outline,
                            color: AppColors.error,
                            size: 48,
                          ),
                          SizedBox(height: 12),
                          Text(
                            '${l10n.errorOccurred}: ${snapshot.error}',
                            style: TextStyle(color: AppColors.error),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }

            final data = snapshot.data ?? {};
            final newSpecies = List<String>.from(data['new_species'] ?? []);
            final hourlyCounts = List<dynamic>.from(
              data['species_hourly_counts'] ?? [],
            );
            final cacheBuster = _cacheBuster;

            return Column(
              children: [
                TopProgressBar(isLoading: isWaiting),
                Expanded(
                  child: Stack(
                    children: [
                      ListView(
                        controller: _scrollController,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        addRepaintBoundaries: true,
                        children: [
                  // Header card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.primaryLight.withOpacity(0.2),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryLight.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  widget.reportIcon,
                                  color: AppColors.primaryLight,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.reportTitle,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  if (data['period_start'] != null)
                                    Text(
                                      '${data['period_start']} — ${data['period_end']}',
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                          const Divider(height: 30),
                          // Stats row
                          Row(
                            children: [
                              _statBox(
                                AppLocalizations.of(context)!
                                    .detectionsCount(0)
                                    .replaceAll(' 0', '')
                                    .replaceAll('0 ', '')
                                    .trim(),
                                '${data['total_detections'] ?? 0}',
                                data['total_percent_change'],
                              ),
                              const SizedBox(width: 12),
                              _statBox(
                                AppLocalizations.of(
                                  context,
                                )!.speciesToday.split('\n').first,
                                '${data['unique_species'] ?? 0}',
                                null,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // New species
                  if (newSpecies.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.new_releases,
                                  color: AppColors.primaryLight,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  AppLocalizations.of(context)!.newSpecies,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              children: newSpecies
                                  .map(
                                    (s) => ActionChip(
                                      label: Text(
                                        s,
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.primaryLight,
                                        ),
                                      ),
                                      backgroundColor: AppColors.cardElevated,
                                      side: BorderSide(
                                        color: AppColors.primaryLight
                                            .withOpacity(0.3),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 4,
                                      ),
                                      onPressed: () {
                                        final query = Uri.encodeComponent(s);
                                        context.push(
                                          '/recordings?tab=2&fromDate=${widget.fromDate ?? ''}&toDate=${widget.toDate ?? ''}&species=$query',
                                        );
                                      },
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],

                  // Hourly distribution chart
                  if (hourlyCounts.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: SpeciesHourlyHeatmapWidget(
                        hourlyCounts: hourlyCounts,
                        hourlyWeather: data['hourly_weather'] as List?,
                      ),
                    ),
                  ],

                  // Radial Insights (Hourly activity & Species diversity)
                  ReportInsightsWidget(
                    speciesHourlyCounts: data['species_hourly_counts'] ?? [],
                    species: data['species'] ?? [],
                    reportType: widget.reportType == ReportType.daily
                        ? InsightReportType.daily
                        : widget.reportType == ReportType.weekly
                        ? InsightReportType.weekly
                        : InsightReportType.monthly,
                  ),

                  // LDFCS Charts (Daily)
                  if (widget.fromDate == widget.toDate &&
                      widget.fromDate != null)
                    Consumer(
                      builder: (context, ref, child) {
                        final hasStd = data['ldfcs_standard_available'] == true;
                        final hasInd = data['ldfcs_indices_available'] == true;
                        final stdFile = data['ldfcs_standard_file'] as String?;
                        final indFile = data['ldfcs_indices_file'] as String?;

                        if (!hasStd && !hasInd) return const SizedBox.shrink();

                        return Column(
                          children: [
                            const SizedBox(height: 16),
                            if (hasStd && stdFile != null)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: LdfcsChartWidget(
                                  imageUrl: ApiConfig.chartImage(stdFile),
                                  title: AppLocalizations.of(
                                    context,
                                  )!.ldfcsStandardTitle,
                                  description: AppLocalizations.of(
                                    context,
                                  )!.ldfcsDescription,
                                  hourlyWeather:
                                      data['hourly_weather'] as List?,
                                  cacheBuster: cacheBuster,
                                ),
                              ),
                            if (hasInd && indFile != null)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: LdfcsChartWidget(
                                  imageUrl: ApiConfig.chartImage(indFile),
                                  title: AppLocalizations.of(
                                    context,
                                  )!.ldfcsIndicesTitle,
                                  description: AppLocalizations.of(
                                    context,
                                  )!.ldfcsDescription,
                                  hourlyWeather:
                                      data['hourly_weather'] as List?,
                                  cacheBuster: cacheBuster,
                                ),
                              ),
                          ],
                        );
                      },
                    ),

                  // Detections Giornaliere (TimelineChartWidget)
                  if (data['daily_trend'] != null &&
                      (data['daily_trend'] as List).isNotEmpty) ...[
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.black26
                              : Colors.grey.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.divider),
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.timeline,
                                  color: AppColors.primaryLight,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                  Text(
                                    l10n.dailyDetections,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Checkbox(
                                  value: _showTemp,
                                  onChanged: (v) =>
                                      setState(() => _showTemp = v ?? false),
                                ),
                                  Text(
                                    l10n.temperature,
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                  const SizedBox(width: 16),
                                  Checkbox(
                                    value: _showWind,
                                    onChanged: (v) =>
                                        setState(() => _showWind = v ?? false),
                                  ),
                                  Text(
                                    l10n.wind,
                                    style: const TextStyle(fontSize: 13),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 250,
                              child: TimelineChartWidget(
                                dailyData: data['daily_trend'] as List,
                                showTemp: _showTemp,
                                showWind: _showWind,
                                showUniqueSpecies: true,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],

                  // Mappa di Densità (TrendsHeatmapWidget)
                  if (data['daily_hourly'] != null &&
                      (data['daily_hourly'] as List).isNotEmpty) ...[
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.black26
                              : Colors.grey.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.divider),
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.grid_on,
                                  color: AppColors.primaryLight,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                  Text(
                                    l10n.densityMapSunInfo,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            TrendsHeatmapWidget(
                              dailyHourly: data['daily_hourly'] as List,
                              sunInfo: data['sun_info'] as List? ?? [],
                              showBox: false,
                              padding: EdgeInsets.zero,
                              startDate: widget.fromDate,
                              endDate: widget.toDate,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  // LDFCS Charts (Weekly / Monthly)
                  if (widget.reportType != ReportType.daily &&
                      data['daily_trend'] != null)
                    Column(
                      children: [
                        const SizedBox(height: 24),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: WeeklyLdfcsWidget(
                            dailyTrend: data['daily_trend'] as List,
                            type: 'standard',
                            reportType: widget.reportType,
                            cacheBuster: cacheBuster,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: WeeklyLdfcsWidget(
                            dailyTrend: data['daily_trend'] as List,
                            type: 'indices',
                            reportType: widget.reportType,
                            cacheBuster: cacheBuster,
                          ),
                        ),
                      ],
                    ),
                        ],
                      ),
                      if (isWaiting)
                        Positioned.fill(
                          child: IgnorePointer(
                            child: ColoredBox(
                              color: AppColors.background.withValues(
                                alpha: 0.45,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _statBox(String label, String value, dynamic pctChange) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.cardElevated,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryLight,
              ),
            ),
            SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(fontSize: 12, color: AppColors.textHint),
            ),
            if (pctChange != null)
              Builder(
                builder: (_) {
                  final pct = pctChange as num;
                  return Text(
                    '${pct >= 0 ? '+' : ''}$pct%',
                    style: TextStyle(
                      fontSize: 11,
                      color: pct >= 0 ? AppColors.success : AppColors.error,
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
