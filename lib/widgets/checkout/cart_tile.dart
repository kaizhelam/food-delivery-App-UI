import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/food.dart';
import '../../state/cart.dart';
import '../../theme.dart';
import '../dish_3d.dart';

/// One row in the cart: framed dish art, name + tagline + line total,
/// and a − qty + control wired straight to the [CartModel].
class CartTile extends StatelessWidget {
  const CartTile({super.key, required this.food, required this.qty});

  final Food food;
  final int qty;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white10, width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: RadialGradient(
                center: const Alignment(-0.2, -0.3),
                radius: 1.1,
                colors: [
                  food.colorA.withValues(alpha: 0.42),
                  food.colorB.withValues(alpha: 0.16),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: food.colorB.withValues(alpha: 0.28),
                  blurRadius: 16,
                  spreadRadius: -4,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            alignment: Alignment.center,
            child: DishThumb(food: food, size: 72),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  food.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15.5,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  food.tagline,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.inkSoft,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '\$${(food.price * qty).toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                      TextSpan(
                        text: '   \$${food.price.toStringAsFixed(2)} ea',
                        style: const TextStyle(
                          color: AppColors.inkSoft,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          _QtyControl(food: food, qty: qty),
        ],
      ),
    );
  }
}

class _QtyControl extends StatelessWidget {
  const _QtyControl({required this.food, required this.qty});

  final Food food;
  final int qty;

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartModel>();
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgElevated,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        children: [
          _miniBtn(Icons.remove_rounded, () => cart.remove(food)),
          SizedBox(
            width: 26,
            child: Center(
              child: Text(
                '$qty',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
          _miniBtn(Icons.add_rounded, () => cart.add(food)),
        ],
      ),
    );
  }

  Widget _miniBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(4),
        width: 28,
        height: 28,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [AppColors.accent, AppColors.accentAlt],
          ),
        ),
        child: Icon(icon, size: 16, color: Colors.white),
      ),
    );
  }
}
