import 'package:flutter/material.dart';

import '../../models/food.dart';
import '../../theme.dart';
import '../common/stat_chip.dart';

/// Time · served-hot/chilled · calories chips row.
class StatChips extends StatelessWidget {
  const StatChips({super.key, required this.food});

  final Food food;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        StatChip(
          icon: Icons.schedule_rounded,
          label: '${food.minutes} min',
          color: AppColors.inkSoft,
        ),
        const SizedBox(width: 10),
        StatChip(
          icon: food.hot ? Icons.whatshot_rounded : Icons.ac_unit_rounded,
          label: food.hot ? 'Served hot' : 'Chilled',
          color: food.hot ? AppColors.accent : const Color(0xFF5B86E5),
        ),
        const SizedBox(width: 10),
        StatChip(
          icon: Icons.local_fire_department_rounded,
          label: '${food.calories} kcal',
          color: AppColors.accentAlt,
        ),
      ],
    );
  }
}
