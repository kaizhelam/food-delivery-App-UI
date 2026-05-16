import 'package:flutter/material.dart';

import '../../theme.dart';
import 'order_stages.dart';

/// Vertical status timeline. Completed steps fill with a check, the
/// current step gets a light ring, and the connector below it fills as
/// the [fill] animation progresses through the current stage.
class OrderTimeline extends StatelessWidget {
  const OrderTimeline({
    super.key,
    required this.stage,
    required this.fill,
  });

  final int stage;
  final Animation<double> fill;

  bool get _delivered => stage >= kOrderStages.length - 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 8),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white10, width: 1),
      ),
      child: Column(
        children: [
          for (int i = 0; i < kOrderStages.length; i++) _step(i),
        ],
      ),
    );
  }

  Widget _step(int i) {
    final done = i < stage;
    final active = i == stage;
    final isLast = i == kOrderStages.length - 1;
    const connectorH = 40.0;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: (done || active)
                    ? const LinearGradient(
                        colors: [AppColors.accent, AppColors.accentAlt],
                      )
                    : null,
                color: (done || active) ? null : AppColors.bgElevated,
                border: Border.all(
                  color: active
                      ? Colors.white.withValues(alpha: 0.85)
                      : (done ? Colors.transparent : Colors.white24),
                  width: active ? 2 : 1.5,
                ),
              ),
              child: Icon(
                done ? Icons.check_rounded : kOrderStages[i].icon,
                size: 17,
                color: (done || active) ? Colors.white : AppColors.inkSoft,
              ),
            ),
            if (!isLast)
              AnimatedBuilder(
                animation: fill,
                builder: (context, _) {
                  final frac = i < stage
                      ? 1.0
                      : (i == stage && !_delivered ? fill.value : 0.0);
                  return Container(
                    width: 3,
                    height: connectorH,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    alignment: Alignment.topCenter,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: Colors.white12,
                    ),
                    child: SizedBox(
                      width: 3,
                      height: connectorH * frac,
                      child: const DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(2)),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [AppColors.accent, AppColors.accentAlt],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: 4, bottom: isLast ? 6 : 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  kOrderStages[i].title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: (done || active)
                        ? AppColors.ink
                        : AppColors.inkSoft,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  kOrderStages[i].subtitle,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppColors.inkSoft,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
