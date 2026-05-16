import 'package:flutter/material.dart';

import '../../models/food.dart';
import '../../theme.dart';
import 'spicy_meter.dart';

/// Star rating + review count on the left, spicy meter on the right.
class RatingRow extends StatelessWidget {
  const RatingRow({super.key, required this.food});

  final Food food;

  static String _compact(int n) {
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}k';
    return '$n';
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.star_rounded, color: AppColors.accent, size: 19),
        const SizedBox(width: 5),
        Text(
          food.rating.toStringAsFixed(1),
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
        ),
        const SizedBox(width: 6),
        Text(
          '(${_compact(food.reviews)} reviews)',
          style: const TextStyle(color: AppColors.inkSoft, fontSize: 13),
        ),
        const Spacer(),
        SpicyMeter(level: food.spicy),
      ],
    );
  }
}
