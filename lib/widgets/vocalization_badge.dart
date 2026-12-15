import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class VocalizationBadge extends StatelessWidget {
  final String? vocalization;
  final double? vocConfidence;
  final bool compact;
  final bool showConfidence;

  static const Color songColor = Color(0xFF26A69A); // Teal
  static const Color flightCallColor = Color(0xFF42A5F5); // Sky Blue
  static const Color callColor = Color(0xFFFFA726); // Amber
  static const Color unclassifiedColor = Color(0xFF78909C); // BlueGrey

  const VocalizationBadge({
    super.key,
    required this.vocalization,
    this.vocConfidence,
    this.compact = false,
    this.showConfidence = false,
  });

  static Color colorFor(String key) {
    switch (key) {
      case 'song':
        return songColor;
      case 'flight_call':
        return flightCallColor;
      case 'call':
        return callColor;
      default:
        return unclassifiedColor;
    }
  }

  static IconData iconFor(String key) {
    switch (key) {
      case 'song':
        return Icons.music_note_rounded;
      case 'flight_call':
        return Icons.flight_takeoff_rounded;
      case 'call':
        return Icons.graphic_eq_rounded;
      default:
        return Icons.label_outline;
    }
  }

  static String labelFor(BuildContext context, String key) {
    final l10n = AppLocalizations.of(context)!;
    switch (key) {
      case 'song':
        return l10n.vocalizationSong;
      case 'flight_call':
        return l10n.vocalizationFlightCall;
      case 'call':
        return l10n.vocalizationCall;
      case 'unclassified':
        return l10n.vocalizationUnclassified;
      default:
        return key;
    }
  }

  String? get _normalized {
    final raw = vocalization?.trim().toLowerCase();
    if (raw == null || raw.isEmpty) return null;
    if (raw == 'song' || raw == 'flight_call' || raw == 'call') return raw;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final key = _normalized;
    if (key == null) return const SizedBox.shrink();

    final color = colorFor(key);
    final label = labelFor(context, key);
    final text = (showConfidence && vocConfidence != null)
        ? '$label · ${(vocConfidence! * 100).toStringAsFixed(0)}%'
        : label;

    if (compact) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withValues(alpha: 0.45)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(iconFor(key), size: 11, color: color),
            const SizedBox(width: 3),
            Text(
              text,
              style: TextStyle(
                color: color,
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0.25),
            color.withValues(alpha: 0.10),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(iconFor(key), size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact inline summary of vocalization counts (Tutte | Canto | In volo | Richiamo)
/// shown on container rows (species / hour headers in Recordings).
/// Auto-hides when no detections have a vocalization classification.
class VocalizationCountsRow extends StatelessWidget {
  final int? total;
  final int song;
  final int flightCall;
  final int call;

  const VocalizationCountsRow({
    super.key,
    this.total,
    required this.song,
    required this.flightCall,
    required this.call,
  });

  bool get hasClassified => (song + flightCall + call) > 0;

  @override
  Widget build(BuildContext context) {
    if (!hasClassified) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;

    Widget buildPill({
      IconData? icon,
      required String label,
      required int count,
      required Color color,
    }) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: color.withValues(alpha: 0.38)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 10.5, color: color),
              const SizedBox(width: 3),
            ],
            Text(
              '$label $count',
              style: TextStyle(
                color: color,
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    }

    return Wrap(
      spacing: 5,
      runSpacing: 4,
      children: [
        if (total != null && total! > 0)
          buildPill(
            label: l10n.vocalizationAll,
            count: total!,
            color: VocalizationBadge.unclassifiedColor,
          ),
        if (song > 0)
          buildPill(
            icon: VocalizationBadge.iconFor('song'),
            label: l10n.vocalizationSong,
            count: song,
            color: VocalizationBadge.songColor,
          ),
        if (flightCall > 0)
          buildPill(
            icon: VocalizationBadge.iconFor('flight_call'),
            label: l10n.vocalizationFlightCall,
            count: flightCall,
            color: VocalizationBadge.flightCallColor,
          ),
        if (call > 0)
          buildPill(
            icon: VocalizationBadge.iconFor('call'),
            label: l10n.vocalizationCall,
            count: call,
            color: VocalizationBadge.callColor,
          ),
      ],
    );
  }
}
