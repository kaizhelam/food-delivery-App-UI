import 'package:flutter/material.dart';

/// Lightweight frosted surface — a translucent light gradient with a 1px
/// specular border. Deliberately uses NO backdrop blur: a real blur has
/// to re-sample everything behind it every frame, which is what made the
/// cards stutter while the carousel scrolled. This stays buttery smooth.
class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    required this.child,
    this.radius = 28,
    this.opacity = 0.07,
    this.padding = EdgeInsets.zero,
  });

  final Widget child;
  final double radius;
  final double opacity;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withValues(alpha: opacity + 0.06),
              Colors.white.withValues(alpha: opacity * 0.4),
            ],
          ),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.12),
            width: 1,
          ),
        ),
        child: child,
      ),
    );
  }
}
