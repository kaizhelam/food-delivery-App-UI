import 'package:flutter/material.dart';

import '../../models/food.dart';
import '../dish_3d.dart';

/// The big floating 3D dish at the top of the detail screen. [dishKey]
/// marks it as the launch point for the fly-to-cart animation.
class DishHero extends StatelessWidget {
  const DishHero({
    super.key,
    required this.dishKey,
    required this.food,
    this.height = 268,
    this.size = 264,
  });

  final GlobalKey dishKey;
  final Food food;
  final double height;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Center(
        child: KeyedSubtree(
          key: dishKey,
          child: Dish3D(food: food, size: size, shadow: false),
        ),
      ),
    );
  }
}
