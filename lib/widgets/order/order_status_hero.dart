import 'package:flutter/material.dart';

import '../../theme.dart';
import 'order_stages.dart';

/// The big status emblem + title/subtitle + ETA pill. Calm and static —
/// it only does a quiet fade/scale when [stageIndex] changes.
class OrderStatusHero extends StatelessWidget {
  const OrderStatusHero({
    super.key,
    required this.stageIndex,
    required this.stage,
    required this.delivered,
    required this.remainingMin,
  });

  final int stageIndex;
  final OrderStage stage;
  final bool delivered;
  final int remainingMin;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 380),
            transitionBuilder: (c, a) => FadeTransition(
              opacity: a,
              child: ScaleTransition(
                scale: Tween(begin: 0.94, end: 1.0).animate(a),
                child: c,
              ),
            ),
            child: Container(
              key: ValueKey(stageIndex),
              width: 104,
              height: 104,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.card,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.06),
                  width: 1,
                ),
              ),
              alignment: Alignment.center,
              child: Container(
                width: 76,
                height: 76,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [AppColors.accent, AppColors.accentAlt],
                  ),
                ),
                child: Icon(stage.icon, size: 36, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 22),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 320),
            child: Column(
              key: ValueKey(stageIndex),
              children: [
                Text(
                  stage.title,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  stage.subtitle,
                  style: const TextStyle(
                    color: AppColors.inkSoft,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: Colors.white10, width: 1),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  delivered
                      ? Icons.check_circle_rounded
                      : Icons.schedule_rounded,
                  size: 17,
                  color: AppColors.accent,
                ),
                const SizedBox(width: 8),
                Text(
                  delivered
                      ? 'Delivered just now'
                      : 'Arriving in ~$remainingMin min',
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
