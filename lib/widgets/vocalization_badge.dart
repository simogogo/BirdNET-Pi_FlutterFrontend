import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class VocalizationBadge extends StatelessWidget {
  final String? vocalization;
  final double? vocConfidence;
  final bool compact;
  final bool showConfidence;

  const VocalizationBadge({
    super.key,
    required this.vocalization,
    this.vocConfidence,
    this.compact = false,
    this.showConfidence = false,
  });

  String? get _normalized {
    final raw = vocalization?.trim().toLowerCase();
    if (raw == null || raw.isEmpty) return null;
    if (raw == 'song' || raw == 'flight_call' || raw == 'call') return raw;
    return null;
  }

  Color _color(String key) {
    switch (key) {
      case 'song':
        return const Color(0xFF26A69A); // Teal
      case 'flight_call':
        return const Color(0xFF42A5F5); // Sky Blue
      case 'call':
        return const Color(0xFFFFA726); // Amber
      default:
        return Colors.blueGrey;
    }
  }

  IconData _icon(String key) {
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

  String _label(BuildContext context, String key) {
    final l10n = AppLocalizations.of(context)!;
    switch (key) {
      case 'song':
        return l10n.vocalizationSong;
      case 'flight_call':
        return l10n.vocalizationFlightCall;
      case 'call':
        return l10n.vocalizationCall;
      default:
        return key;
    }
  }

  @override
  Widget build(BuildContext context) {
    final key = _normalized;
    if (key == null) return const SizedBox.shrink();

    final color = _color(key);
    final label = _label(context, key);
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
            Icon(_icon(key), size: 11, color: color),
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
          Icon(_icon(key), size: 14, color: color),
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
