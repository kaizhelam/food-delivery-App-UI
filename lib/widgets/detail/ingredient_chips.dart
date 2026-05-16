import 'package:flutter/material.dart';

import '../../models/food.dart';
import '../../theme.dart';

/// Wrapping row of emoji + label ingredient chips.
class IngredientChips extends StatelessWidget {
  const IngredientChips({super.key, required this.food});

  final Food food;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final ing in food.ingredients)
          Container(
            padding: const EdgeInsets.fromLTRB(10, 8, 16, 8),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: Colors.white12, width: 1),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(ing.emoji, style: const TextStyle(fontSize: 16)),
                const SizedBox(width: 8),
                Text(
                  ing.label,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
