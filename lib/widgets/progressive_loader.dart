import 'package:flutter/material.dart';
import '../config/theme.dart';

/// Barra lineare sottile posizionabile sotto AppBar o pannelli filtro senza
/// causare salti di layout quando il caricamento termina.
class TopProgressBar extends StatelessWidget {
  final bool isLoading;
  final double height;

  const TopProgressBar({
    super.key,
    required this.isLoading,
    this.height = 3,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: isLoading
          ? LinearProgressIndicator(
              minHeight: height,
              color: AppColors.primaryLight,
              backgroundColor: Colors.transparent,
            )
          : null,
    );
  }
}

/// Loader centrato con spinner e testo descrittivo per il caricamento iniziale.
class CenteredLoadingIndicator extends StatelessWidget {
  final String message;

  const CenteredLoadingIndicator({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(color: AppColors.primaryLight),
          const SizedBox(height: 12),
          Text(
            message,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

/// Loader inline per sezioni espandibili (barra lineare + spinner compatto + testo).
class InlineLoadingIndicator extends StatelessWidget {
  final String message;

  const InlineLoadingIndicator({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        LinearProgressIndicator(
          minHeight: 2.5,
          color: AppColors.primaryLight,
          backgroundColor: Colors.transparent,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  color: AppColors.primaryLight,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                message,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Pulsante pillola per caricare il batch successivo di elementi.
class LoadMoreButton extends StatelessWidget {
  final int nextBatch;
  final int displayedCount;
  final int totalCount;
  final VoidCallback onPressed;

  const LoadMoreButton({
    super.key,
    required this.nextBatch,
    required this.displayedCount,
    required this.totalCount,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(
          Icons.expand_more,
          size: 18,
          color: AppColors.primaryLight,
        ),
        label: Text(
          '+$nextBatch  ($displayedCount / $totalCount)',
          style: TextStyle(color: AppColors.primaryLight),
        ),
        style: OutlinedButton.styleFrom(
          side: BorderSide(
            color: AppColors.primaryLight.withValues(alpha: 0.4),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
