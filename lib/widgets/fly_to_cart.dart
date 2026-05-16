import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/food.dart';
import 'dish_3d.dart';

/// Flies the dish image from [sourceKey] into [cartKey], trailing a
/// stream of soft dots tinted from the dish's own colours.
///
/// No rotation, no chip — just the food, a gentle launch pop, a
/// colour-linked dot trail, and a soft landing ring. [onArrive] fires
/// a beat before it lands so the cart badge pop feels continuous.
///
/// Safe to call repeatedly — each call owns its overlay entry.
void flyToCart({
  required BuildContext context,
  required GlobalKey sourceKey,
  required GlobalKey cartKey,
  required Food food,
  required VoidCallback onArrive,
}) {
  final overlay = Overlay.of(context, rootOverlay: true);
  final srcBox = sourceKey.currentContext?.findRenderObject() as RenderBox?;
  final dstBox = cartKey.currentContext?.findRenderObject() as RenderBox?;
  if (srcBox == null || dstBox == null) {
    onArrive();
    return;
  }

  final start = srcBox.localToGlobal(srcBox.size.center(Offset.zero));
  final end = dstBox.localToGlobal(dstBox.size.center(Offset.zero));

  late OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _FlyingDish(
      food: food,
      start: start,
      end: end,
      onArrive: onArrive,
      onDone: () => entry.remove(),
    ),
  );
  overlay.insert(entry);
}

class _FlyingDish extends StatefulWidget {
  const _FlyingDish({
    required this.food,
    required this.start,
    required this.end,
    required this.onArrive,
    required this.onDone,
  });

  final Food food;
  final Offset start;
  final Offset end;
  final VoidCallback onArrive;
  final VoidCallback onDone;

  @override
  State<_FlyingDish> createState() => _FlyingDishState();
}

class _FlyingDishState extends State<_FlyingDish>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 760),
  );

  bool _arrived = false;
  static const double _startSize = 96;
  static const double _endSize = 30;
  static const double _arriveAt = 0.80;

  // Trail sampling.
  static const int _dots = 9;
  static const double _spacing = 0.04;

  @override
  void initState() {
    super.initState();
    _c
      ..addListener(_maybeArrive)
      ..addStatusListener((s) {
        if (s == AnimationStatus.completed) widget.onDone();
      })
      ..forward();
  }

  void _maybeArrive() {
    if (!_arrived && _c.value >= _arriveAt) {
      _arrived = true;
      widget.onArrive();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  /// Quadratic bezier with a lifted control point → a smooth lob that
  /// peaks above both endpoints before settling into the cart.
  Offset _pointAt(double t) {
    final lift = math.max(150.0, (widget.start.dy - widget.end.dy).abs() * 0.5);
    final ctrl = Offset(
      (widget.start.dx + widget.end.dx) / 2,
      math.min(widget.start.dy, widget.end.dy) - lift,
    );
    final u = 1 - t;
    return widget.start * (u * u) + ctrl * (2 * u * t) + widget.end * (t * t);
  }

  Offset _eased(double v) => _pointAt(Curves.easeInOutCubic.transform(v));

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) {
            final v = _c.value;
            final pos = _eased(v);

            // Gentle launch pop, then shrink along the flight.
            final tt = Curves.easeInOutCubic.transform(v);
            final intro = v < 0.18
                ? Curves.easeOutBack.transform(v / 0.18)
                : 1.0;
            final size =
                (_startSize + (_endSize - _startSize) * tt) *
                (0.7 + 0.3 * intro);

            // Hold, then melt into the cart at the very end.
            final fadeT = ((v - 0.86) / 0.14).clamp(0.0, 1.0);
            final opacity = 1 - Curves.easeIn.transform(fadeT);

            // Colour-linked dot trail lagging behind the food.
            final trail = <_Dot>[];
            for (int k = 1; k <= _dots; k++) {
              final tv = v - k * _spacing;
              if (tv <= 0.015) continue;
              final age = k / _dots; // 0 newest … 1 oldest
              final p = _eased(tv);
              final c = Color.lerp(
                widget.food.colorA,
                widget.food.colorB,
                age,
              )!;
              trail.add(
                _Dot(
                  p,
                  (size * 0.16) * (1 - age * 0.7),
                  c.withValues(alpha: (1 - age) * 0.85 * opacity),
                ),
              );
            }

            final children = <Widget>[
              // The trail, drawn behind the food.
              Positioned.fill(
                child: CustomPaint(painter: _TrailPainter(trail)),
              ),
              // Soft colour halo so the food reads on any background.
              Positioned(
                left: pos.dx - size * 0.62,
                top: pos.dy - size * 0.62,
                child: Opacity(
                  opacity: opacity * 0.55,
                  child: Container(
                    width: size * 1.24,
                    height: size * 1.24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          widget.food.colorA.withValues(alpha: 0.5),
                          widget.food.colorA.withValues(alpha: 0),
                        ],
                        stops: const [0.25, 1.0],
                      ),
                    ),
                  ),
                ),
              ),
              // The food image itself — no chip, no rotation.
              Positioned(
                left: pos.dx - size / 2,
                top: pos.dy - size / 2,
                child: Opacity(
                  opacity: opacity,
                  child: DishThumb(food: widget.food, size: size),
                ),
              ),
            ];

            // Soft landing ring at the cart.
            if (v >= _arriveAt) {
              final b = ((v - _arriveAt) / (1 - _arriveAt)).clamp(0.0, 1.0);
              children.add(
                Positioned(
                  left: widget.end.dx - 38,
                  top: widget.end.dy - 38,
                  child: CustomPaint(
                    size: const Size(76, 76),
                    painter: _RingPulse(b, widget.food.colorA),
                  ),
                ),
              );
            }

            return Stack(children: children);
          },
        ),
      ),
    );
  }
}

class _Dot {
  const _Dot(this.p, this.r, this.c);
  final Offset p;
  final double r;
  final Color c;
}

/// Soft glowing dots flowing along the food's path.
class _TrailPainter extends CustomPainter {
  _TrailPainter(this.dots);

  final List<_Dot> dots;

  @override
  void paint(Canvas canvas, Size size) {
    for (final d in dots) {
      canvas.drawCircle(
        d.p,
        d.r,
        Paint()
          ..color = d.c
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
      );
      // Bright core for the freshest, largest dots.
      if (d.r > 6) {
        canvas.drawCircle(
          d.p,
          d.r * 0.4,
          Paint()
            ..color = Colors.white.withValues(alpha: d.c.a * 0.5),
        );
      }
    }
  }

  @override
  bool shouldRepaint(_TrailPainter old) => true;
}

/// One soft expanding ring that flashes where the food lands.
class _RingPulse extends CustomPainter {
  _RingPulse(this.t, this.color);

  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final ease = Curves.easeOutCubic.transform(t);
    final fade = (1 - t).clamp(0.0, 1.0);
    canvas.drawCircle(
      center,
      6 + 30 * ease,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5 * fade
        ..color = color.withValues(alpha: 0.6 * fade),
    );
  }

  @override
  bool shouldRepaint(_RingPulse old) => old.t != t || old.color != color;
}
