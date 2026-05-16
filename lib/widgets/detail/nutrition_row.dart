import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../models/food.dart';
import '../../theme.dart';

/// Row of four animated macro rings (calories / protein / carbs / fat).
class NutritionRow extends StatelessWidget {
  const NutritionRow({super.key, required this.food});

  final Food food;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _MacroCard('Calories', food.calories, 1000, 'kcal', AppColors.accentAlt),
        const SizedBox(width: 12),
        _MacroCard('Protein', food.protein, 60, 'g', const Color(0xFF4ADE80)),
        const SizedBox(width: 12),
        _MacroCard('Carbs', food.carbs, 120, 'g', const Color(0xFFFFC93D)),
        const SizedBox(width: 12),
        _MacroCard('Fat', food.fat, 60, 'g', const Color(0xFF5B86E5)),
      ],
    );
  }
}

class _MacroCard extends StatelessWidget {
  const _MacroCard(this.label, this.value, this.max, this.unit, this.color);

  final String label;
  final int value;
  final int max;
  final String unit;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (_, v, _) {
                final frac = (value / max).clamp(0.0, 1.0);
                return SizedBox(
                  width: 46,
                  height: 46,
                  child: CustomPaint(
                    painter: _RingPainter(frac * v, color),
                    child: Center(
                      child: Text(
                        '${(value * v).round()}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.inkSoft,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              unit,
              style: TextStyle(
                fontSize: 10,
                color: AppColors.inkSoft.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A thin progress ring used by the macro cards.
class _RingPainter extends CustomPainter {
  _RingPainter(this.t, this.color);

  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 3;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..color = Colors.white.withValues(alpha: 0.08),
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * t,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.t != t || old.color != color;
}
