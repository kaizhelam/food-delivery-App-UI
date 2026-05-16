import 'package:flutter/material.dart';

import '../../models/food.dart';
import '../floating_food_card.dart';

/// The swipeable stack of dish cards. Share its [controller] with a
/// [CarouselDots] so the dots glide in sync; [onSelect] fires when a
/// card is tapped.
class FoodCarousel extends StatelessWidget {
  const FoodCarousel({
    super.key,
    required this.controller,
    required this.onSelect,
  });

  final PageController controller;
  final ValueChanged<Food> onSelect;

  double get _page {
    if (controller.hasClients && controller.position.haveDimensions) {
      return controller.page ?? 0;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final page = _page;
        return PageView.builder(
          controller: controller,
          itemCount: kMenu.length,
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, i) {
            return FloatingFoodCard(
              food: kMenu[i],
              page: i - page,
              onTap: () => onSelect(kMenu[i]),
            );
          },
        );
      },
    );
  }
}
