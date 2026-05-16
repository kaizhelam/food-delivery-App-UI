import 'package:flutter/material.dart';

import '../../models/food.dart';
import '../../theme.dart';
import '../common/entrance.dart';
import '../common/section_title.dart';
import 'add_to_cart_bar.dart';
import 'ingredient_chips.dart';
import 'nutrition_row.dart';
import 'qty_stepper.dart';
import 'rating_row.dart';
import 'stat_chips.dart';

/// The rounded elevated panel: scrollable dish info (title + qty,
/// rating, chips, about, ingredients, nutrition) with the add-to-cart
/// bar pinned at the bottom. Sections fade in staggered off [entrance].
class DetailInfoPanel extends StatelessWidget {
  const DetailInfoPanel({
    super.key,
    required this.food,
    required this.entrance,
    required this.qty,
    required this.onQty,
    required this.justAdded,
    required this.onAdd,
  });

  final Food food;
  final Animation<double> entrance;
  final int qty;
  final ValueChanged<int> onQty;
  final bool justAdded;
  final VoidCallback onAdd;

  /// Each section a step later in the entrance timeline.
  Widget _step(int i, Widget child) => Entrance(
    animation: entrance,
    start: 0.18 + i * 0.08,
    length: 0.5,
    dy: 30,
    child: child,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.bgElevated,
        borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
      ),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(28, 28, 28, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _step(
                    0,
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            food.name,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ),
                        QtyStepper(qty: qty, onChanged: onQty),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  _step(1, RatingRow(food: food)),
                  const SizedBox(height: 18),
                  _step(2, StatChips(food: food)),
                  const SizedBox(height: 24),
                  _step(3, const SectionTitle('About this dish')),
                  const SizedBox(height: 10),
                  _step(
                    3,
                    Text(
                      food.about,
                      style: const TextStyle(
                        color: AppColors.inkSoft,
                        height: 1.6,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _step(4, const SectionTitle('Ingredients')),
                  const SizedBox(height: 12),
                  _step(4, IngredientChips(food: food)),
                  const SizedBox(height: 24),
                  _step(5, const SectionTitle('Nutrition')),
                  const SizedBox(height: 12),
                  _step(5, NutritionRow(food: food)),
                ],
              ),
            ),
          ),
          AddToCartBar(
            food: food,
            qty: qty,
            justAdded: justAdded,
            onAdd: onAdd,
          ),
        ],
      ),
    );
  }
}
