import 'package:flutter/material.dart';

/// Wrap any widget to make it fade + rise + gently scale into view,
/// driven by a shared entrance [animation]. Stagger items by giving
/// each a later [start] (0–1 fraction of the controller).
///
/// ```dart
/// Entrance(animation: _intro, start: 0.0, child: HomeHeader())
/// Entrance(animation: _intro, start: 0.2, child: FoodCarousel())
/// ```
class Entrance extends StatelessWidget {
  const Entrance({
    super.key,
    required this.animation,
    required this.child,
    this.start = 0.0,
    this.length = 0.5,
    this.dy = 28,
  });

  final Animation<double> animation;
  final Widget child;
  final double start;
  final double length;
  final double dy;

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: Interval(
        start.clamp(0.0, 1.0),
        (start + length).clamp(0.0, 1.0),
        curve: Curves.easeOutCubic,
      ),
    );
    return AnimatedBuilder(
      animation: curved,
      builder: (_, child) {
        final v = curved.value;
        return Opacity(
          opacity: v,
          child: Transform.translate(
            offset: Offset(0, dy * (1 - v)),
            child: Transform.scale(scale: 0.96 + 0.04 * v, child: child),
          ),
        );
      },
      child: child,
    );
  }
}
