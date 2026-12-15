import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../l10n/app_localizations.dart';
import '../config/theme.dart';
import 'vocalization_badge.dart';

class TimelineChartWidget extends StatelessWidget {
  final List<dynamic> dailyData;
  final bool showTemp;
  final bool showWind;
  final bool showUniqueSpecies;
  final bool showByVocalization;
  final List<dynamic>? dailyVocalizationData;
  final Color? barColor;

  const TimelineChartWidget({
    super.key,
    required this.dailyData,
    required this.showTemp,
    required this.showWind,
    this.showUniqueSpecies = false,
    this.showByVocalization = false,
    this.dailyVocalizationData,
    this.barColor,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (dailyData.isEmpty) return Center(child: Text(l10n.noData));

    // Generate Continuous Data list
    final List<Map<String, dynamic>> continuousData = [];
    final startDate = DateTime.parse(dailyData.first['date'] as String);
    final endDate = DateTime.parse(dailyData.last['date'] as String);
    final totalDays = endDate.difference(startDate).inDays + 1;

    final Map<String, Map<String, dynamic>> dataMap = {
      for (var e in dailyData) e['date'] as String: Map<String, dynamic>.from(e)
    };

    final bool useStackedVoc =
        showByVocalization &&
        dailyVocalizationData != null &&
        dailyVocalizationData!.isNotEmpty;

    final Map<String, Map<String, dynamic>> vocMap = useStackedVoc
        ? {
            for (var e in dailyVocalizationData!)
              e['date'] as String: Map<String, dynamic>.from(e)
          }
        : const {};

    for (int i = 0; i < totalDays; i++) {
      final d = startDate.add(Duration(days: i));
      final dateStr = DateFormat('yyyy-MM-dd').format(d);
      if (dataMap.containsKey(dateStr)) {
        continuousData.add(dataMap[dateStr]!);
      } else {
        continuousData.add({
          'date': dateStr,
          'count': 0,
          'unique_species': 0,
          'avg_temp': null,
          'avg_wind': null,
        });
      }
    }

    double maxCount = 1.0;
    double maxTemp = 1.0;
    double maxWind = 1.0;

    for (var e in continuousData) {
      final count = (e['count'] as num?)?.toInt() ?? 0;
      final uniqueCount = (e['unique_species'] as num?)?.toInt() ?? 0;
      final temp = (e['avg_temp'] as num?)?.toDouble() ?? 0.0;
      final wind = (e['avg_wind'] as num?)?.toDouble() ?? 0.0;

      if (count > maxCount) maxCount = count.toDouble();
      if (uniqueCount > maxCount) maxCount = uniqueCount.toDouble();
      if (useStackedVoc) {
        final v = vocMap[e['date'] as String];
        if (v != null) {
          final vTotal =
              ((v['song'] as num?)?.toInt() ?? 0) +
              ((v['flight_call'] as num?)?.toInt() ?? 0) +
              ((v['call'] as num?)?.toInt() ?? 0) +
              ((v['unclassified'] as num?)?.toInt() ?? 0);
          if (vTotal > maxCount) maxCount = vTotal.toDouble();
        }
      }
      if (temp > maxTemp) maxTemp = temp;
      if ((wind * 1.60934) > maxWind) maxWind = wind * 1.60934;
    }
    maxCount = maxCount * 1.2; // Padding top

    final double barWidth = continuousData.length > 50
        ? 4
        : (continuousData.length > 20 ? 8 : 14);
    final double groupSpace = continuousData.length > 50
        ? 2
        : (continuousData.length > 20 ? 6 : 12);

    final Color activeBarColor =
        (barColor ?? AppColors.primaryLight).withValues(alpha: 0.72);

    final barGroups = continuousData.asMap().entries.map((entry) {
      final index = entry.key;
      final dateStr = entry.value['date'] as String;
      final count = (entry.value['count'] as num?)?.toInt() ?? 0;
      final uniqueCount = (entry.value['unique_species'] as num?)?.toInt() ?? 0;

      if (useStackedVoc) {
        final v = vocMap[dateStr];
        final song = (v?['song'] as num?)?.toInt() ?? 0;
        final flight = (v?['flight_call'] as num?)?.toInt() ?? 0;
        final call = (v?['call'] as num?)?.toInt() ?? 0;
        final unclass = (v?['unclassified'] as num?)?.toInt() ?? 0;
        final total = song + flight + call + unclass;

        final stackItems = <BarChartRodStackItem>[];
        double cursor = 0;
        if (song > 0) {
          stackItems.add(
            BarChartRodStackItem(
              cursor,
              cursor + song,
              VocalizationBadge.songColor,
            ),
          );
          cursor += song;
        }
        if (flight > 0) {
          stackItems.add(
            BarChartRodStackItem(
              cursor,
              cursor + flight,
              VocalizationBadge.flightCallColor,
            ),
          );
          cursor += flight;
        }
        if (call > 0) {
          stackItems.add(
            BarChartRodStackItem(
              cursor,
              cursor + call,
              VocalizationBadge.callColor,
            ),
          );
          cursor += call;
        }
        if (unclass > 0) {
          stackItems.add(
            BarChartRodStackItem(
              cursor,
              cursor + unclass,
              VocalizationBadge.unclassifiedColor.withValues(alpha: 0.55),
            ),
          );
          cursor += unclass;
        }

        return BarChartGroupData(
          x: index,
          barRods: [
            BarChartRodData(
              toY: total.toDouble(),
              rodStackItems: stackItems,
              color: Colors.transparent,
              width: barWidth,
              borderRadius: BorderRadius.circular(4),
            ),
          ],
        );
      }

      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: count.toDouble(),
            color: activeBarColor,
            width: barWidth,
            borderRadius: BorderRadius.circular(4),
          ),
          if (showUniqueSpecies) ...[
            BarChartRodData(
              toY: uniqueCount.toDouble(),
              color: Colors.greenAccent.withValues(alpha: 0.6),
              width: barWidth,
              borderRadius: BorderRadius.circular(4),
            ),
          ]
        ],
      );
    }).toList();

    List<LineChartBarData> lineBars = [];

    if (showTemp) {
      lineBars.add(
        LineChartBarData(
          spots: continuousData.asMap().entries.where((entry) => entry.value['avg_temp'] != null).map((entry) {
            final index = entry.key;
            final temp = (entry.value['avg_temp'] as num).toDouble();
            final scaledY = maxTemp > 0
                ? (temp / maxTemp) * (maxCount * 0.8)
                : 0.0;
            return FlSpot(index.toDouble(), scaledY);
          }).toList(),
          isCurved: true,
          color: Colors.orangeAccent.withValues(alpha: 0.6),
          barWidth: 1.2,
          dotData: const FlDotData(show: false),
        ),
      );
    }

    if (showWind) {
      lineBars.add(
        LineChartBarData(
          spots: continuousData.asMap().entries.where((entry) => entry.value['avg_wind'] != null).map((entry) {
            final index = entry.key;
            final windMph = (entry.value['avg_wind'] as num).toDouble();
            final wind = windMph * 1.60934;
            final scaledY = maxWind > 0
                ? (wind / maxWind) * (maxCount * 0.8)
                : 0.0;
            return FlSpot(index.toDouble(), scaledY);
          }).toList(),
          isCurved: true,
          color: Colors.cyanAccent.withValues(alpha: 0.6),
          barWidth: 1.2,
          dotData: const FlDotData(show: false),
        ),
      );
    }

    return Stack(
      children: [
        BarChart(
          BarChartData(
            alignment: BarChartAlignment.spaceBetween,
            groupsSpace: groupSpace,
            maxY: maxCount,
            minY: 0,
            barGroups: barGroups,
            barTouchData: BarTouchData(
              touchTooltipData: BarTouchTooltipData(
                getTooltipColor: (_) => Colors.blueGrey.shade900,
                getTooltipItem: (group, groupIndex, rod, rodIndex) {
                  final entry = continuousData[group.x.toInt()];
                  final date = entry['date'] as String;
                  final count = (entry['count'] as num?)?.toInt() ?? 0;
                  final uniqueCount = (entry['unique_species'] as num?)?.toInt() ?? 0;
                  final temp = (entry['avg_temp'] as num?)?.toDouble();
                  final wind = (entry['avg_wind'] as num?)?.toDouble();

                  String text = '${l10n.dateLabel}: $date\n${l10n.detectionsLabel}: $count';
                  if (useStackedVoc) {
                    final v = vocMap[date];
                    final song = (v?['song'] as num?)?.toInt() ?? 0;
                    final flight = (v?['flight_call'] as num?)?.toInt() ?? 0;
                    final call = (v?['call'] as num?)?.toInt() ?? 0;
                    final unclass = (v?['unclassified'] as num?)?.toInt() ?? 0;
                    if (song > 0) text += '\n${l10n.vocalizationSong}: $song';
                    if (flight > 0) text += '\n${l10n.vocalizationFlightCall}: $flight';
                    if (call > 0) text += '\n${l10n.vocalizationCall}: $call';
                    if (unclass > 0) text += '\n${l10n.vocalizationUnclassified}: $unclass';
                  }
                  if (showUniqueSpecies) text += '\n${l10n.species}: $uniqueCount';
                  if (showTemp) text += '\n${l10n.temperature}: ${temp != null ? "${temp.toStringAsFixed(1)}°C" : l10n.notAvailable}';
                  if (showWind) text += '\n${l10n.wind}: ${wind != null ? "${(wind * 1.60934).toStringAsFixed(1)} km/h" : l10n.notAvailable}';

                  return BarTooltipItem(
                    text,
                    const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  );
                },
              ),
            ),
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (val, meta) {
                    final index = val.toInt();
                    final totalCount = continuousData.length;
                    if (totalCount == 0 || index < 0 || index >= totalCount) {
                      return const SizedBox.shrink();
                    }

                    final bool isDesktop =
                        MediaQuery.of(context).size.width > 700;
                    final int maxLabels = isDesktop ? 8 : 4;
                    final int interval = (totalCount / (maxLabels - 1)).ceil();

                    final bool isLast = index == totalCount - 1;
                    if (index % interval != 0 && !isLast) {
                      return const SizedBox.shrink();
                    }

                    final date = continuousData[index]['date'] as String;
                    return Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        DateFormat('dd/MM').format(DateTime.parse(date)),
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 35,
                  getTitlesWidget: (value, meta) => Text(
                    '${value.toInt()}',
                    style: TextStyle(fontSize: 10, color: AppColors.textHint),
                  ),
                ),
              ),
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
            ),
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              getDrawingHorizontalLine: (val) => FlLine(
                color: AppColors.divider.withValues(alpha: 0.1),
                strokeWidth: 1,
              ),
            ),
            borderData: FlBorderData(show: false),
          ),
        ),
        if (lineBars.isNotEmpty)
          IgnorePointer(
            child: LineChart(
              LineChartData(
                minX: 0,
                maxX: continuousData.length > 1
                    ? (continuousData.length - 1).toDouble()
                    : 1.0,
                minY: 0,
                maxY: maxCount,
                lineBarsData: lineBars,
                titlesData: const FlTitlesData(show: false),
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
              ),
            ),
          ),
      ],
    );
  }
}
