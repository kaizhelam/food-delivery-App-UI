import 'package:flutter/material.dart';

import '../../theme.dart';

/// Three flame icons filled up to the dish's heat [level] (0 = "Mild").
class SpicyMeter extends StatelessWidget {
  const SpicyMeter({super.key, required this.level});

  final int level;

  @override
  Widget build(BuildContext context) {
    if (level <= 0) {
      return const Text(
        'Mild',
        style: TextStyle(color: AppColors.inkSoft, fontSize: 13),
      );
    }
    return Row(
      children: List.generate(3, (i) {
        return Icon(
          Icons.local_fire_department_rounded,
          size: 17,
          color: i < level
              ? AppColors.accentAlt
              : AppColors.inkSoft.withValues(alpha: 0.3),
        );
      }),
    );
  }
}
