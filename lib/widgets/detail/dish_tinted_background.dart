import 'package:flutter/material.dart';

import '../../models/food.dart';
import '../../theme.dart';

/// Full-screen backdrop tinted by the dish's own colours at the top,
/// fading down into the flat elevated panel colour (so there's no seam
/// where the details panel begins).
class DishTintedBackground extends StatelessWidget {
  const DishTintedBackground({super.key, required this.food});

  final Food food;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.alphaBlend(
              food.colorA.withValues(alpha: 0.34),
              AppColors.bgElevated,
            ),
            Color.alphaBlend(
              food.colorB.withValues(alpha: 0.16),
              AppColors.bgElevated,
            ),
            AppColors.bgElevated,
          ],
          stops: const [0.0, 0.30, 0.52],
        ),
      ),
      child: const SizedBox.expand(),
    );
  }
}
