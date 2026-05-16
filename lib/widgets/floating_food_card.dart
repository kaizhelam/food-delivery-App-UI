import 'package:flutter/material.dart';

import '../models/food.dart';
import '../theme.dart';
import 'dish_3d.dart';
import 'glass.dart';
import 'pressable.dart';

/// A premium glass carousel card. The 3D dish breaks out above the panel
/// for depth; neighbouring cards scale + fade for a parallax stack.
class FloatingFoodCard extends StatelessWidget {
  const FloatingFoodCard({
    super.key,
    required this.food,
    required this.page,
    required this.onTap,
  });

  final Food food;

  /// Signed distance of this card from the viewport centre.
  final double page;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // Ease the raw page distance so the swipe glides instead of snapping.
    final dist = page.abs().clamp(0.0, 1.0);
    final t = Curves.easeOutCubic.transform(dist);
    final scale = 1 - t * 0.16;
    final fade = 1 - t * 0.42;
    final arc = t * 30; // side cards settle slightly lower → gentle arc

    return Pressable(
      onTap: onTap,
      scale: 0.97,
      child: Transform.translate(
        offset: Offset(0, arc),
        child: Transform.scale(
          scale: scale,
          child: Opacity(
            opacity: fade,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 28, 8, 18),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final cardW = constraints.maxWidth;
                  final dishSize = cardW * 0.92;
                  return Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.topCenter,
                    children: [
                      // Glass body — content lives in the lower half.
                      Padding(
                        padding: EdgeInsets.only(top: dishSize * 0.52),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(36),
                            boxShadow: [
                              BoxShadow(
                                color: food.colorB.withValues(
                                  alpha: 0.34 * fade,
                                ),
                                blurRadius: 55,
                                spreadRadius: -10,
                                offset: const Offset(0, 30),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(36),
                            child: Stack(
                              children: [
                                // Soft same-colour stage light — clipped to
                                // the card so it never washes the background.
                                Positioned(
                                  top: -dishSize * 0.16,
                                  left: 0,
                                  right: 0,
                                  child: IgnorePointer(
                                    child: Container(
                                      height: dishSize * 0.62,
                                      decoration: BoxDecoration(
                                        gradient: RadialGradient(
                                          center: Alignment.topCenter,
                                          radius: 0.95,
                                          colors: [
                                            food.colorA.withValues(
                                              alpha: 0.34 * fade,
                                            ),
                                            food.colorA.withValues(alpha: 0),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                GlassPanel(
                                  radius: 36,
                                  padding: EdgeInsets.fromLTRB(
                                    26,
                                    dishSize * 0.46,
                                    26,
                                    26,
                                  ),
                                  child: _info(),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // 3D dish pops out of the top of the card.
                      Positioned(
                        top: 0,
                        child: Dish3D(
                          food: food,
                          size: dishSize,
                          shadow: false,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _info() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            const Icon(Icons.star_rounded, color: AppColors.accent, size: 18),
            const SizedBox(width: 4),
            Text(
              food.rating.toStringAsFixed(1),
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            ),
            const SizedBox(width: 14),
            const Icon(
              Icons.schedule_rounded,
              color: AppColors.inkSoft,
              size: 16,
            ),
            const SizedBox(width: 4),
            Text(
              '${food.minutes} min',
              style: const TextStyle(color: AppColors.inkSoft, fontSize: 13),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          food.name,
          style: const TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.w800,
            height: 1.05,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          food.tagline,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: AppColors.inkSoft, fontSize: 13),
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text.rich(
              TextSpan(
                children: [
                  const TextSpan(
                    text: '\$',
                    style: TextStyle(
                      color: AppColors.accent,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  TextSpan(
                    text: food.price.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                gradient: LinearGradient(colors: [food.colorA, food.colorB]),
                boxShadow: [
                  BoxShadow(
                    color: food.colorB.withValues(alpha: 0.5),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Order',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 16,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
