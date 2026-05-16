import 'package:flutter/material.dart';

import '../../theme.dart';

/// Page indicator that interpolates with the carousel: each dot grows
/// and brightens in proportion to how centred its card is. Pass the
/// same [controller] you gave [FoodCarousel].
class CarouselDots extends StatelessWidget {
  const CarouselDots({
    super.key,
    required this.controller,
    required this.count,
  });

  final PageController controller;
  final int count;

  double get _page {
    if (controller.hasClients && controller.position.haveDimensions) {
      return controller.page ?? 0;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    const inactive = Color(0x4D9C8FA6);
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final page = _page;
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(count, (i) {
            final t = (1 - (i - page).abs()).clamp(0.0, 1.0);
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 3.5),
              height: 7,
              width: 7 + 20 * t,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                gradient: LinearGradient(
                  colors: [
                    Color.lerp(inactive, AppColors.accent, t)!,
                    Color.lerp(inactive, AppColors.accentAlt, t)!,
                  ],
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
