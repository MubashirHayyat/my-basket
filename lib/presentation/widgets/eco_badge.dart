import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Eco score badge widget
class EcoBadge extends StatelessWidget {
  final double score;

  const EcoBadge({
    super.key,
    required this.score,
  });

  Color get _scoreColor {
    if (score >= 80) return AppColors.ecoScoreExcellent;
    if (score >= 60) return AppColors.ecoScoreGood;
    if (score >= 40) return AppColors.ecoScoreFair;
    return AppColors.ecoScorePoor;
  }


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _scoreColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.eco,
            size: 14,
            color: Colors.white,
          ),
          const SizedBox(width: 4),
          Text(
            '${score.toInt()}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

