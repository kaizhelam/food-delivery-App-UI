import 'package:flutter/material.dart';

import '../../models/food.dart';
import '../../theme.dart';
import '../pressable.dart';

/// Pinned bottom bar: animated total price + the add-to-cart button
/// (which morphs to a check while [justAdded] is true).
class AddToCartBar extends StatelessWidget {
  const AddToCartBar({
    super.key,
    required this.food,
    required this.qty,
    required this.justAdded,
    required this.onAdd,
  });

  final Food food;
  final int qty;
  final bool justAdded;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.bgElevated,
        border: Border(top: BorderSide(color: Colors.white10, width: 1)),
      ),
      padding: const EdgeInsets.fromLTRB(28, 16, 28, 0),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total price',
                  style: TextStyle(color: AppColors.inkSoft, fontSize: 12),
                ),
                const SizedBox(height: 2),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: food.price, end: food.price * qty),
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeOut,
                  builder: (_, v, _) => Text(
                    '\$${v.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Pressable(
                scale: 0.96,
                onTap: justAdded ? null : onAdd,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeOut,
                  height: 60,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    gradient: const LinearGradient(
                      colors: [AppColors.accent, AppColors.accentAlt],
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        justAdded
                            ? Icons.check_rounded
                            : Icons.shopping_bag_rounded,
                        color: Colors.white,
                        size: 19,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        justAdded ? 'Added to cart' : 'Add to cart',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
