import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/food.dart';

/// A dish that gently floats straight up and down — nothing else. The
/// motion eases at the top and bottom for a soft, premium hover, and is
/// fully independent of the carousel so swiping never disturbs it.
/// Shared via [Hero] across screens.
class Dish3D extends StatefulWidget {
  const Dish3D({
    super.key,
    required this.food,
    required this.size,
    this.shadow = true,
  });

  final Food food;
  final double size;

  /// Grounded contact shadow under the plate. Off for carousel cards
  /// where the dish sits at the top and the shadow would land on the
  /// card body as a dark blob.
  final bool shadow;

  @override
  State<Dish3D> createState() => _Dish3DState();
}

class _Dish3DState extends State<Dish3D> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final f = widget.food;
    final s = widget.size;

    return Hero(
      tag: 'plate-${f.id}',
      flightShuttleBuilder: (_, _, _, _, _) =>
          _DishVisual(food: f, size: s, controller: _c, shadow: widget.shadow),
      child: _DishVisual(
        food: f,
        size: s,
        controller: _c,
        shadow: widget.shadow,
      ),
    );
  }
}

class _DishVisual extends StatelessWidget {
  const _DishVisual({
    required this.food,
    required this.size,
    required this.controller,
    required this.shadow,
  });

  final Food food;
  final double size;
  final AnimationController controller;
  final bool shadow;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: AnimatedBuilder(
        animation: controller,
        // The art is built once; only the transform rebuilds per frame.
        builder: (context, child) {
          final v = Curves.easeInOut.transform(controller.value);
          // -1 (lowest) … +1 (highest) — drives both lift and shadow.
          final lift = (v - 0.5) * 2;
          final dy = lift * size * 0.08;
          return Stack(
            children: [
              // Grounded contact shadow — shrinks & fades as the dish
              // floats up, so the plate reads as a real 3D object.
              if (shadow)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: size * 0.06,
                  child: Center(
                    child: Transform.scale(
                      scale: 1 - lift * 0.18,
                      child: Container(
                        width: size * 0.62,
                        height: size * 0.16,
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            colors: [
                              Colors.black.withValues(
                                alpha: (0.40 - lift * 0.12).clamp(0.0, 1.0),
                              ),
                              Colors.black.withValues(alpha: 0),
                            ],
                            stops: const [0.15, 1.0],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              Transform.translate(offset: Offset(0, dy), child: child),
            ],
          );
        },
        child: CustomPaint(
          size: Size.square(size),
          painter: _DishPainter(food),
        ),
      ),
    );
  }
}

/// A tiny static painted dish for cart rows / thumbnails.
class DishThumb extends StatelessWidget {
  const DishThumb({super.key, required this.food, this.size = 54});

  final Food food;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: ClipRect(
        child: Transform.translate(
          // Gentle lift so the plated art sits optically centred.
          offset: Offset(0, size * 0.04),
          child: Transform.scale(
            scale: 1.06,
            child: CustomPaint(
              painter: _DishPainter(food),
              size: Size.square(size),
            ),
          ),
        ),
      ),
    );
  }
}

// ───────────────────────────── painting ─────────────────────────────

class _DishPainter extends CustomPainter {
  _DishPainter(this.food);

  final Food food;

  @override
  void paint(Canvas canvas, Size size) {
    switch (food.kind) {
      case FoodKind.burger:
        _burger(canvas, size);
      case FoodKind.pizza:
        _pizza(canvas, size);
      case FoodKind.ramen:
        _ramen(canvas, size);
      case FoodKind.sushi:
        _sushi(canvas, size);
      case FoodKind.salad:
        _salad(canvas, size);
      case FoodKind.taco:
        _taco(canvas, size);
      case FoodKind.donut:
        _donut(canvas, size);
      case FoodKind.steak:
        _steak(canvas, size);
      case FoodKind.pancakes:
        _pancakes(canvas, size);
      case FoodKind.gelato:
        _gelato(canvas, size);
    }
  }

  @override
  bool shouldRepaint(_DishPainter old) => old.food.id != food.id;

  // ── shared shading helpers ───────────────────────────────────────

  /// An extruded glossy ellipse (a "slice" with visible side thickness).
  void _disc(
    Canvas c,
    double cx,
    double cy,
    double rx,
    double ry,
    double thick,
    List<Color> face,
    Color side,
  ) {
    if (thick > 0) {
      final sp = Paint()..color = side;
      c.drawOval(
        Rect.fromCenter(
          center: Offset(cx, cy + thick),
          width: rx * 2,
          height: ry * 2,
        ),
        sp,
      );
      c.drawRect(Rect.fromLTRB(cx - rx, cy, cx + rx, cy + thick), sp);
    }
    final top = Rect.fromCenter(
      center: Offset(cx, cy),
      width: rx * 2,
      height: ry * 2,
    );
    c.drawOval(
      top,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.4, -0.7),
          radius: 1.1,
          colors: face,
        ).createShader(top),
    );
  }

  /// A lit sphere with a soft specular dot (tomato, pepperoni, berry…).
  void _sphere(Canvas c, Offset o, double r, List<Color> cols) {
    c.drawCircle(
      o,
      r,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.4, -0.4),
          colors: cols,
        ).createShader(Rect.fromCircle(center: o, radius: r)),
    );
    c.drawCircle(
      o.translate(-r * 0.3, -r * 0.34),
      r * 0.24,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.55)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
    );
  }

  void _leaf(
    Canvas c,
    Offset o,
    double len,
    double wid,
    double ang,
    List<Color> cols,
  ) {
    c.save();
    c.translate(o.dx, o.dy);
    c.rotate(ang);
    final path = Path()
      ..moveTo(0, -len / 2)
      ..quadraticBezierTo(wid / 2, 0, 0, len / 2)
      ..quadraticBezierTo(-wid / 2, 0, 0, -len / 2)
      ..close();
    final r = Rect.fromCenter(center: Offset.zero, width: wid, height: len);
    c.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: cols,
        ).createShader(r),
    );
    c.drawLine(
      Offset(0, -len / 2),
      Offset(0, len / 2),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.12)
        ..strokeWidth = 1,
    );
    c.restore();
  }

  /// A ceramic bowl (for ramen / salad). Returns the broth-surface rect.
  Rect _bowl(Canvas c, Size s, List<Color> body) {
    final w = s.width;
    final cx = w / 2;
    final cy = w * 0.50;
    final rx = w * 0.40;
    final ry = w * 0.15;

    final bowl = Path()
      ..moveTo(cx - rx, cy)
      ..quadraticBezierTo(cx - rx * 0.96, cy + w * 0.36, cx, cy + w * 0.36)
      ..quadraticBezierTo(cx + rx * 0.96, cy + w * 0.36, cx + rx, cy)
      ..arcToPoint(
        Offset(cx - rx, cy),
        radius: Radius.elliptical(rx, ry),
        clockwise: false,
      );
    c.drawPath(
      bowl,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: body,
        ).createShader(Rect.fromLTWH(cx - rx, cy, rx * 2, w * 0.4)),
    );
    // Rim highlight.
    c.drawArc(
      Rect.fromCenter(center: Offset(cx, cy), width: rx * 2, height: ry * 2),
      math.pi,
      math.pi,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.012
        ..color = Colors.white.withValues(alpha: 0.30),
    );
    return Rect.fromCenter(
      center: Offset(cx, cy),
      width: rx * 1.86,
      height: ry * 1.78,
    );
  }

  // ── burger ───────────────────────────────────────────────────────

  void _burger(Canvas c, Size s) {
    final w = s.width;
    final cx = w / 2;

    // Bottom bun.
    _disc(c, cx, w * 0.66, w * 0.32, w * 0.095, w * 0.05, [
      const Color(0xFFF0B36B),
      const Color(0xFFCE8A45),
    ], const Color(0xFFB5712F));
    // Patty.
    _disc(c, cx, w * 0.595, w * 0.345, w * 0.085, w * 0.055, [
      const Color(0xFF6E4429),
      const Color(0xFF402411),
    ], const Color(0xFF2C1808));
    // Cheese with two drips.
    final cheese = Paint()..color = const Color(0xFFFFC247);
    final drip = Path()
      ..moveTo(cx - w * 0.30, w * 0.55)
      ..lineTo(cx - w * 0.24, w * 0.62)
      ..lineTo(cx - w * 0.18, w * 0.55)
      ..moveTo(cx + w * 0.16, w * 0.55)
      ..lineTo(cx + w * 0.23, w * 0.63)
      ..lineTo(cx + w * 0.30, w * 0.55);
    c.drawPath(drip, cheese);
    _disc(c, cx, w * 0.55, w * 0.34, w * 0.045, 0, [
      const Color(0xFFFFD45E),
      const Color(0xFFF2A938),
    ], const Color(0xFFF2A938));
    // Lettuce frill.
    final lettuce = Path()..moveTo(cx - w * 0.35, w * 0.54);
    for (int i = 0; i < 9; i++) {
      final x = cx - w * 0.35 + (w * 0.70) * (i + 1) / 9;
      lettuce.quadraticBezierTo(x - w * 0.04, w * 0.585, x, w * 0.545);
    }
    lettuce
      ..lineTo(cx + w * 0.35, w * 0.50)
      ..lineTo(cx - w * 0.35, w * 0.50)
      ..close();
    c.drawPath(
      lettuce,
      Paint()
        ..shader =
            const LinearGradient(
              colors: [Color(0xFF8FCB5A), Color(0xFF5FA336)],
            ).createShader(
              Rect.fromLTWH(cx - w * 0.35, w * 0.50, w * 0.7, w * 0.1),
            ),
    );
    // Tomato.
    _disc(c, cx, w * 0.50, w * 0.30, w * 0.04, 0, [
      const Color(0xFFFF6B5E),
      const Color(0xFFD83A33),
    ], const Color(0xFFD83A33));
    // Top bun dome.
    final domeR = Rect.fromCenter(
      center: Offset(cx, w * 0.40),
      width: w * 0.66,
      height: w * 0.40,
    );
    c.drawArc(
      domeR,
      math.pi,
      math.pi,
      true,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.4, -0.3),
          radius: 1.0,
          colors: const [Color(0xFFF7C079), Color(0xFFD58E40)],
        ).createShader(domeR),
    );
    c.drawRect(
      Rect.fromLTRB(cx - w * 0.33, w * 0.40, cx + w * 0.33, w * 0.42),
      Paint()..color = const Color(0xFFD58E40),
    );
    // Sesame seeds.
    final seed = Paint()..color = const Color(0xFFFBE9C4);
    const seeds = [
      [-0.16, 0.34],
      [0.0, 0.30],
      [0.17, 0.345],
      [-0.09, 0.40],
      [0.10, 0.40],
      [-0.22, 0.40],
      [0.21, 0.41],
    ];
    for (final p in seeds) {
      c.save();
      c.translate(cx + w * p[0], w * p[1]);
      c.rotate(p[0] * 2);
      c.drawOval(
        Rect.fromCenter(
          center: Offset.zero,
          width: w * 0.035,
          height: w * 0.02,
        ),
        seed,
      );
      c.restore();
    }
    // Gloss.
    c.drawOval(
      Rect.fromCenter(
        center: Offset(cx - w * 0.12, w * 0.31),
        width: w * 0.26,
        height: w * 0.10,
      ),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.20)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
  }

  // ── pizza ────────────────────────────────────────────────────────

  void _pizza(Canvas c, Size s) {
    final w = s.width;
    final cx = w / 2;
    final cy = w * 0.52;
    final rx = w * 0.40;
    final ry = w * 0.29;

    // Crust + side.
    _disc(c, cx, cy, rx, ry, w * 0.05, [
      const Color(0xFFE9B361),
      const Color(0xFFC2823A),
    ], const Color(0xFFA9692B));
    // Cheese.
    final cheeseR = Rect.fromCenter(
      center: Offset(cx, cy),
      width: rx * 1.68,
      height: ry * 1.66,
    );
    c.drawOval(
      cheeseR,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0xFFFFE08A), Color(0xFFF2B64C)],
        ).createShader(cheeseR),
    );
    // Sauce / char blots.
    final blot = Paint()..color = const Color(0x33B23A1E);
    for (final p in const [
      [-0.18, -0.05],
      [0.16, 0.08],
      [0.05, -0.12],
      [-0.10, 0.13],
    ]) {
      c.drawCircle(Offset(cx + rx * p[0], cy + ry * p[1]), w * 0.035, blot);
    }
    // Pepperoni.
    for (int i = 0; i < 6; i++) {
      final a = i / 6 * 2 * math.pi + 0.4;
      final o = Offset(
        cx + math.cos(a) * rx * 0.56,
        cy + math.sin(a) * ry * 0.54,
      );
      _sphere(c, o, w * 0.055, [
        const Color(0xFFE85C42),
        const Color(0xFFB32E1C),
      ]);
      c.drawCircle(
        o,
        w * 0.055,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * 0.008
          ..color = const Color(0x55772012),
      );
    }
    // Basil.
    for (final p in const [
      [0.0, 0.0],
      [-0.34, -0.18],
      [0.32, 0.16],
    ]) {
      _leaf(
        c,
        Offset(cx + rx * p[0], cy + ry * p[1]),
        w * 0.10,
        w * 0.055,
        p[0] * 3,
        const [Color(0xFF4FA83C), Color(0xFF2E7A22)],
      );
    }
  }

  // ── ramen ────────────────────────────────────────────────────────

  void _ramen(Canvas c, Size s) {
    final w = s.width;
    final cx = w / 2;
    final broth = _bowl(c, s, const [Color(0xFFD8412F), Color(0xFF8B2418)]);
    // Broth surface.
    c.drawOval(
      broth,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.3, -0.4),
          colors: const [Color(0xFFE7A24A), Color(0xFFC56A22)],
        ).createShader(broth),
    );
    final cy = broth.center.dy;
    // Noodle nest.
    final noodle = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.018
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFFF6E2A8);
    for (int i = 0; i < 5; i++) {
      final y = cy - w * 0.03 + i * w * 0.018;
      c.drawArc(
        Rect.fromCenter(
          center: Offset(cx, y),
          width: w * 0.46,
          height: w * 0.12,
        ),
        math.pi * 0.12,
        math.pi * 0.76,
        false,
        noodle,
      );
    }
    // Soft-boiled egg halves.
    for (final dx in [-0.20, -0.05]) {
      final o = Offset(cx + w * dx, cy - w * 0.02);
      c.drawOval(
        Rect.fromCenter(center: o, width: w * 0.13, height: w * 0.10),
        Paint()..color = const Color(0xFFFFF6E6),
      );
      _sphere(c, o, w * 0.035, [
        const Color(0xFFFFB23E),
        const Color(0xFFE07A12),
      ]);
    }
    // Chashu pork roll.
    final pork = Offset(cx + w * 0.17, cy - w * 0.01);
    _sphere(c, pork, w * 0.06, [
      const Color(0xFFE7B98C),
      const Color(0xFFB8784A),
    ]);
    c.drawCircle(pork, w * 0.028, Paint()..color = const Color(0xFFD98F8F));
    // Nori sheet.
    c.save();
    c.translate(cx - w * 0.30, cy - w * 0.10);
    c.rotate(-0.25);
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, w * 0.12, w * 0.20),
        Radius.circular(w * 0.01),
      ),
      Paint()..color = const Color(0xFF173027),
    );
    c.restore();
    // Scallions.
    for (final p in const [
      [0.04, -0.05],
      [-0.12, 0.04],
      [0.20, -0.06],
      [0.10, 0.05],
    ]) {
      final o = Offset(cx + w * p[0], cy + w * p[1]);
      c.drawCircle(o, w * 0.018, Paint()..color = const Color(0xFF7FB84A));
      c.drawCircle(o, w * 0.008, Paint()..color = const Color(0xFFE9F2D4));
    }
    // Chopsticks resting on the rim.
    final stick = Paint()
      ..strokeWidth = w * 0.022
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFFC98A4E);
    c.drawLine(
      Offset(cx + w * 0.34, cy - w * 0.34),
      Offset(cx - w * 0.05, cy + w * 0.02),
      stick,
    );
    c.drawLine(
      Offset(cx + w * 0.40, cy - w * 0.30),
      Offset(cx + w * 0.02, cy + w * 0.04),
      stick,
    );
  }

  // ── sushi ────────────────────────────────────────────────────────

  void _sushi(Canvas c, Size s) {
    final w = s.width;
    final cx = w / 2;
    final cy = w * 0.56;

    // Slate board (parallelogram for perspective).
    final board = Path()
      ..moveTo(cx - w * 0.40, cy + w * 0.06)
      ..lineTo(cx + w * 0.34, cy + w * 0.06)
      ..lineTo(cx + w * 0.42, cy + w * 0.16)
      ..lineTo(cx - w * 0.32, cy + w * 0.16)
      ..close();
    c.drawPath(
      board,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFF2A2530), Color(0xFF15121B)],
        ).createShader(Rect.fromLTWH(cx - w * 0.40, cy, w * 0.82, w * 0.2)),
    );

    const netas = [
      [-0.22, Color(0xFFF4824B), Color(0xFFD85E2A)], // salmon
      [0.0, Color(0xFFE2503F), Color(0xFFB22F25)], // tuna
      [0.22, Color(0xFFF7C9A6), Color(0xFFE39B6E)], // shrimp
    ];
    for (final n in netas) {
      final bx = cx + w * (n[0] as double);
      // Rice base.
      _disc(c, bx, cy, w * 0.115, w * 0.05, w * 0.05, [
        const Color(0xFFFDF7EC),
        const Color(0xFFE6DBC6),
      ], const Color(0xFFD8CBB0));
      // Neta draped on top.
      final neta = Rect.fromCenter(
        center: Offset(bx, cy - w * 0.035),
        width: w * 0.24,
        height: w * 0.10,
      );
      c.drawRRect(
        RRect.fromRectAndRadius(neta, Radius.circular(w * 0.04)),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [n[1] as Color, n[2] as Color],
          ).createShader(neta),
      );
      // Marbling stripes + gloss.
      final stripe = Paint()
        ..color = Colors.white.withValues(alpha: 0.28)
        ..strokeWidth = w * 0.008;
      for (int i = -1; i <= 1; i++) {
        c.drawLine(
          Offset(bx - w * 0.07 + i * w * 0.05, cy - w * 0.07),
          Offset(bx - w * 0.02 + i * w * 0.05, cy + w * 0.0),
          stripe,
        );
      }
      c.drawOval(
        Rect.fromCenter(
          center: Offset(bx - w * 0.05, cy - w * 0.06),
          width: w * 0.10,
          height: w * 0.03,
        ),
        Paint()..color = Colors.white.withValues(alpha: 0.22),
      );
    }
    // Wasabi mound + ginger curl.
    _sphere(c, Offset(cx + w * 0.36, cy + w * 0.02), w * 0.03, [
      const Color(0xFFAFD06A),
      const Color(0xFF7BA23C),
    ]);
    c.drawArc(
      Rect.fromCenter(
        center: Offset(cx - w * 0.37, cy),
        width: w * 0.10,
        height: w * 0.07,
      ),
      0,
      math.pi * 1.4,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.02
        ..strokeCap = StrokeCap.round
        ..color = const Color(0xFFF3C8C8),
    );
  }

  // ── salad ────────────────────────────────────────────────────────

  void _salad(Canvas c, Size s) {
    final w = s.width;
    final cx = w / 2;
    final bowlTop = _bowl(c, s, const [Color(0xFFF3EEE6), Color(0xFFCFC6B6)]);
    final cy = bowlTop.center.dy;
    c.drawOval(bowlTop, Paint()..color = const Color(0xFFEDE6D6));

    // Leafy mound.
    final rnd = math.Random(7);
    final greens = [
      [const Color(0xFF7CC24A), const Color(0xFF4E8C2A)],
      [const Color(0xFF66B23E), const Color(0xFF3F7A22)],
      [const Color(0xFF98D45F), const Color(0xFF63A436)],
    ];
    for (int i = 0; i < 16; i++) {
      final ang = rnd.nextDouble() * 2 * math.pi;
      final rad = rnd.nextDouble() * w * 0.20;
      final o = Offset(
        cx + math.cos(ang) * rad,
        cy + math.sin(ang) * rad * 0.55 - w * 0.03,
      );
      _leaf(
        c,
        o,
        w * (0.11 + rnd.nextDouble() * 0.05),
        w * 0.07,
        rnd.nextDouble() * math.pi,
        greens[i % greens.length],
      );
    }
    // Cherry tomatoes.
    for (final p in const [
      [-0.16, -0.02],
      [0.14, 0.03],
      [0.02, -0.08],
    ]) {
      _sphere(c, Offset(cx + w * p[0], cy + w * p[1]), w * 0.05, [
        const Color(0xFFFF6155),
        const Color(0xFFC92E26),
      ]);
    }
    // Avocado crescents.
    for (final p in const [
      [-0.05, 0.06],
      [0.12, -0.05],
    ]) {
      final o = Offset(cx + w * p[0], cy + w * p[1]);
      c.drawArc(
        Rect.fromCenter(center: o, width: w * 0.16, height: w * 0.12),
        -0.4,
        math.pi * 0.95,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * 0.035
          ..strokeCap = StrokeCap.round
          ..color = const Color(0xFF9BCB63),
      );
    }
    // Seeds.
    final seed = Paint()..color = const Color(0xFFE9CF86);
    for (int i = 0; i < 14; i++) {
      c.drawCircle(
        Offset(
          cx + (rnd.nextDouble() - 0.5) * w * 0.42,
          cy + (rnd.nextDouble() - 0.5) * w * 0.20,
        ),
        w * 0.009,
        seed,
      );
    }
  }

  // ── taco ─────────────────────────────────────────────────────────

  void _taco(Canvas c, Size s) {
    final w = s.width;
    final cx = w / 2;
    final cy = w * 0.50;
    final lx = cx - w * 0.33;
    final rx = cx + w * 0.33;

    // Folded tortilla shell (crescent).
    final shell = Path()
      ..moveTo(lx, cy)
      ..quadraticBezierTo(cx, cy + w * 0.46, rx, cy)
      ..quadraticBezierTo(cx, cy + w * 0.20, lx, cy)
      ..close();
    c.drawPath(
      shell,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF7C865), Color(0xFFD9933A)],
        ).createShader(Rect.fromLTRB(lx, cy, rx, cy + w * 0.42)),
    );
    // Toasted blister spots.
    final spot = Paint()..color = const Color(0x30000000);
    for (final p in const [
      [-0.16, 0.16],
      [0.10, 0.22],
      [0.0, 0.30],
      [0.20, 0.13],
      [-0.04, 0.12],
    ]) {
      c.drawCircle(Offset(cx + w * p[0], cy + w * p[1]), w * 0.022, spot);
    }
    // Inner shadow under the fillings.
    c.drawPath(
      Path()
        ..moveTo(lx + w * 0.02, cy)
        ..quadraticBezierTo(cx, cy + w * 0.18, rx - w * 0.02, cy)
        ..quadraticBezierTo(cx, cy + w * 0.10, lx + w * 0.02, cy)
        ..close(),
      Paint()..color = const Color(0x33000000),
    );

    // Lettuce frill behind the fillings.
    final lettuce = Path()..moveTo(lx + w * 0.02, cy + w * 0.01);
    for (int i = 0; i < 9; i++) {
      final x = lx + (rx - lx) * (i + 1) / 9;
      lettuce.quadraticBezierTo(x - w * 0.03, cy - w * 0.10, x, cy - w * 0.02);
    }
    lettuce
      ..lineTo(rx, cy + w * 0.02)
      ..lineTo(lx, cy + w * 0.02)
      ..close();
    c.drawPath(
      lettuce,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFF8FCB5A), Color(0xFF5FA336)],
        ).createShader(Rect.fromLTWH(lx, cy - w * 0.12, rx - lx, w * 0.16)),
    );

    // Carne asada mound.
    for (final p in const [
      [-0.15, -0.01],
      [0.0, -0.05],
      [0.15, -0.01],
      [-0.07, 0.01],
      [0.08, 0.01],
    ]) {
      _sphere(c, Offset(cx + w * p[0], cy + w * p[1]), w * 0.058, const [
        Color(0xFF7A4A2B),
        Color(0xFF42230F),
      ]);
    }
    // Cheese shreds.
    final cheese = Paint()
      ..color = const Color(0xFFFFC83D)
      ..strokeWidth = w * 0.013
      ..strokeCap = StrokeCap.round;
    for (final p in const [
      [-0.17, -0.05],
      [-0.02, -0.09],
      [0.11, -0.06],
      [0.19, -0.02],
    ]) {
      c.drawLine(
        Offset(cx + w * p[0], cy + w * p[1]),
        Offset(cx + w * p[0] + w * 0.05, cy + w * p[1] + w * 0.04),
        cheese,
      );
    }
    // Pico de gallo specks (tomato, onion, coriander).
    void dice(double dx, double dy, Color col) {
      c.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(cx + w * dx, cy + w * dy),
            width: w * 0.028,
            height: w * 0.028,
          ),
          Radius.circular(w * 0.006),
        ),
        Paint()..color = col,
      );
    }
    dice(-0.10, -0.04, const Color(0xFFE34D3A));
    dice(0.06, -0.07, const Color(0xFFE34D3A));
    dice(0.17, -0.04, const Color(0xFFEDE5D5));
    dice(-0.19, -0.01, const Color(0xFFEDE5D5));
    dice(0.0, -0.02, const Color(0xFF6FAE3F));
    // Lime crema drizzle.
    final crema = Path()..moveTo(lx + w * 0.06, cy - w * 0.02);
    for (int i = 0; i < 5; i++) {
      final x = lx + w * 0.06 + (rx - lx - w * 0.12) * (i / 4);
      crema.quadraticBezierTo(
        x + w * 0.03,
        cy + (i.isEven ? -w * 0.06 : w * 0.0),
        x + w * 0.066,
        cy - w * 0.02,
      );
    }
    c.drawPath(
      crema,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.014
        ..strokeCap = StrokeCap.round
        ..color = const Color(0xFFFDF7EC),
    );
  }

  // ── donut ────────────────────────────────────────────────────────

  void _donut(Canvas c, Size s) {
    final w = s.width;
    final cx = w / 2;
    final cy = w * 0.50;
    final outRx = w * 0.34, outRy = w * 0.27;
    final holeRx = w * 0.115, holeRy = w * 0.092;

    Rect ov(double dx, double dy, double rx, double ry) => Rect.fromCenter(
      center: Offset(cx + dx, cy + dy),
      width: rx * 2,
      height: ry * 2,
    );

    // Dough side / extrusion.
    c.drawPath(
      Path()
        ..addOval(ov(0, w * 0.055, outRx, outRy))
        ..addOval(ov(0, w * 0.055, holeRx, holeRy))
        ..fillType = PathFillType.evenOdd,
      Paint()..color = const Color(0xFF9A5A2C),
    );
    // Dough top.
    c.drawPath(
      Path()
        ..addOval(ov(0, 0, outRx, outRy))
        ..addOval(ov(0, 0, holeRx, holeRy))
        ..fillType = PathFillType.evenOdd,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.3, -0.5),
          colors: const [Color(0xFFE8A45A), Color(0xFFC07A33)],
        ).createShader(ov(0, 0, outRx, outRy)),
    );
    // Glossy glaze (uses the dish's signature colours) with drips.
    final gOutRx = outRx * 0.96, gOutRy = outRy * 0.94;
    final gHoleRx = holeRx * 1.15, gHoleRy = holeRy * 1.15;
    for (final dx in const [-0.62, -0.18, 0.28, 0.66]) {
      final x = cx + gOutRx * dx;
      final y = cy + gOutRy * 0.84;
      c.drawPath(
        Path()
          ..moveTo(x - w * 0.032, y - w * 0.02)
          ..quadraticBezierTo(x, y + w * 0.075, x + w * 0.032, y - w * 0.02)
          ..close(),
        Paint()..color = food.colorB,
      );
      c.drawCircle(
        Offset(x, y + w * 0.055),
        w * 0.018,
        Paint()..color = food.colorB,
      );
    }
    c.drawPath(
      Path()
        ..addOval(ov(0, -w * 0.012, gOutRx, gOutRy))
        ..addOval(ov(0, -w * 0.012, gHoleRx, gHoleRy))
        ..fillType = PathFillType.evenOdd,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.3, -0.5),
          colors: [food.colorA, food.colorB],
        ).createShader(ov(0, 0, gOutRx, gOutRy)),
    );
    // Top-left gloss arc.
    c.drawArc(
      ov(-w * 0.02, -w * 0.03, gOutRx * 0.78, gOutRy * 0.78),
      math.pi * 1.05,
      math.pi * 0.5,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.02
        ..strokeCap = StrokeCap.round
        ..color = Colors.white.withValues(alpha: 0.35),
    );
    // Rainbow sprinkles.
    final rnd = math.Random(11);
    const cols = [
      0xFFFFFFFF,
      0xFF42D6FF,
      0xFFFFE14D,
      0xFF6BE36B,
      0xFFFF6FB0,
      0xFFB07BFF,
    ];
    for (int i = 0; i < 26; i++) {
      final a = rnd.nextDouble() * 2 * math.pi;
      final rr = (holeRx + gOutRx) / 2 + (rnd.nextDouble() - 0.5) * w * 0.11;
      final x = cx + math.cos(a) * rr;
      final y = cy - w * 0.012 + math.sin(a) * rr * (gOutRy / gOutRx);
      c.save();
      c.translate(x, y);
      c.rotate(rnd.nextDouble() * math.pi);
      c.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset.zero,
            width: w * 0.045,
            height: w * 0.016,
          ),
          Radius.circular(w * 0.01),
        ),
        Paint()..color = Color(cols[i % cols.length]),
      );
      c.restore();
    }
  }

  // ── steak ────────────────────────────────────────────────────────

  void _steak(Canvas c, Size s) {
    final w = s.width;
    final cx = w / 2;
    final cy = w * 0.54;

    // Plate.
    final plate = Rect.fromCenter(
      center: Offset(cx, cy),
      width: w * 0.86,
      height: w * 0.34,
    );
    c.drawOval(
      plate,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.3, -0.5),
          colors: const [Color(0xFF2A2433), Color(0xFF181320)],
        ).createShader(plate),
    );
    c.drawArc(
      plate,
      math.pi,
      math.pi,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.012
        ..color = Colors.white.withValues(alpha: 0.18),
    );

    final stRect = Rect.fromCenter(
      center: Offset(cx, cy - w * 0.02),
      width: w * 0.52,
      height: w * 0.30,
    );
    final steak = Path()
      ..addRRect(RRect.fromRectAndRadius(stRect, Radius.circular(w * 0.11)));
    // Side thickness.
    c.save();
    c.translate(0, w * 0.045);
    c.drawPath(steak, Paint()..color = const Color(0xFF3A1C10));
    c.restore();
    // Seared top.
    c.drawPath(
      steak,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.2, -0.3),
          radius: 1.1,
          colors: const [Color(0xFF7A4326), Color(0xFF4A2412)],
        ).createShader(stRect),
    );
    c.drawOval(
      Rect.fromCenter(
        center: stRect.center,
        width: w * 0.30,
        height: w * 0.15,
      ),
      Paint()..color = const Color(0x553B1410),
    );
    // Grill marks.
    c.save();
    c.clipRRect(RRect.fromRectAndRadius(stRect, Radius.circular(w * 0.11)));
    final mark = Paint()
      ..color = const Color(0x66200A04)
      ..strokeWidth = w * 0.03
      ..strokeCap = StrokeCap.round;
    for (int i = -2; i <= 3; i++) {
      final x = cx + i * w * 0.10;
      c.drawLine(
        Offset(x - w * 0.10, cy - w * 0.18),
        Offset(x + w * 0.10, cy + w * 0.14),
        mark,
      );
    }
    c.restore();
    // Soft sear gloss.
    c.drawOval(
      Rect.fromCenter(
        center: Offset(cx - w * 0.08, cy - w * 0.10),
        width: w * 0.20,
        height: w * 0.06,
      ),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.10)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    // Herb butter pat.
    final bRect = Rect.fromCenter(
      center: Offset(cx + w * 0.02, cy - w * 0.06),
      width: w * 0.16,
      height: w * 0.10,
    );
    c.drawRRect(
      RRect.fromRectAndRadius(bRect, Radius.circular(w * 0.02)),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFE9A6), Color(0xFFE9B84F)],
        ).createShader(bRect),
    );
    c.drawCircle(
      Offset(cx - w * 0.02, cy - w * 0.08),
      w * 0.02,
      Paint()..color = Colors.white.withValues(alpha: 0.5),
    );
    // Rosemary sprig.
    c.save();
    c.translate(cx + w * 0.10, cy - w * 0.06);
    c.rotate(-0.5);
    c.drawLine(
      Offset.zero,
      Offset(0, -w * 0.22),
      Paint()
        ..color = const Color(0xFF3E6B33)
        ..strokeWidth = w * 0.012
        ..strokeCap = StrokeCap.round,
    );
    for (int i = 0; i < 6; i++) {
      final yy = -w * 0.22 * (i / 6);
      _leaf(c, Offset(w * 0.018, yy), w * 0.05, w * 0.014, 0.7, const [
        Color(0xFF4FA83C),
        Color(0xFF2E7A22),
      ]);
      _leaf(c, Offset(-w * 0.018, yy), w * 0.05, w * 0.014, -0.7, const [
        Color(0xFF4FA83C),
        Color(0xFF2E7A22),
      ]);
    }
    c.restore();
    // Cracked pepper.
    final rnd = math.Random(5);
    for (int i = 0; i < 10; i++) {
      c.drawCircle(
        Offset(
          cx + (rnd.nextDouble() - 0.5) * w * 0.42,
          cy + (rnd.nextDouble() - 0.5) * w * 0.22,
        ),
        w * 0.006,
        Paint()..color = const Color(0xFF15100C),
      );
    }
  }

  // ── pancakes ─────────────────────────────────────────────────────

  void _pancakes(Canvas c, Size s) {
    final w = s.width;
    final cx = w / 2;

    final plate = Rect.fromCenter(
      center: Offset(cx, w * 0.66),
      width: w * 0.84,
      height: w * 0.30,
    );
    c.drawOval(
      plate,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.3, -0.5),
          colors: const [Color(0xFFF3EEE6), Color(0xFFCFC6B6)],
        ).createShader(plate),
    );
    c.drawArc(
      plate,
      math.pi,
      math.pi,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.012
        ..color = Colors.white.withValues(alpha: 0.30),
    );

    // Stack bottom → top.
    for (int i = 0; i < 4; i++) {
      _disc(
        c,
        cx,
        w * 0.60 - i * w * 0.072,
        w * 0.30 - i * w * 0.006,
        w * 0.075,
        w * 0.052,
        [const Color(0xFFF6C46A), const Color(0xFFDFA046)],
        const Color(0xFFB87B33),
      );
    }
    final topY = w * 0.60 - 3 * w * 0.072;

    // Maple cascade.
    final syrup = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFB5641F), Color(0xFF7E3F13)],
      ).createShader(Rect.fromLTWH(cx - w * 0.30, topY - w * 0.05, w * 0.6, w * 0.5));
    final pool = Path()..moveTo(cx - w * 0.26, topY);
    for (int i = 0; i < 6; i++) {
      final x = cx - w * 0.26 + (w * 0.52) * (i + 1) / 6;
      pool.quadraticBezierTo(x - w * 0.04, topY + w * 0.05, x, topY + w * 0.005);
    }
    pool
      ..lineTo(cx + w * 0.27, topY + w * 0.02)
      ..quadraticBezierTo(
        cx + w * 0.30,
        topY + w * 0.20,
        cx + w * 0.24,
        topY + w * 0.26,
      )
      ..quadraticBezierTo(
        cx + w * 0.22,
        topY + w * 0.10,
        cx + w * 0.16,
        topY + w * 0.10,
      )
      ..lineTo(cx - w * 0.18, topY + w * 0.08)
      ..quadraticBezierTo(
        cx - w * 0.26,
        topY + w * 0.22,
        cx - w * 0.28,
        topY + w * 0.10,
      )
      ..close();
    c.drawPath(pool, syrup);

    // Butter pat.
    final bRect = Rect.fromCenter(
      center: Offset(cx + w * 0.03, topY - w * 0.03),
      width: w * 0.16,
      height: w * 0.10,
    );
    c.drawRRect(
      RRect.fromRectAndRadius(bRect, Radius.circular(w * 0.02)),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFF0B8), Color(0xFFF1C964)],
        ).createShader(bRect),
    );
    c.drawCircle(
      Offset(cx - w * 0.01, topY - w * 0.05),
      w * 0.018,
      Paint()..color = Colors.white.withValues(alpha: 0.55),
    );
    // Blueberries.
    for (final dx in const [-0.16, -0.07, 0.14]) {
      _sphere(c, Offset(cx + w * dx, topY - w * 0.02), w * 0.035, const [
        Color(0xFF6C7BE0),
        Color(0xFF35327A),
      ]);
    }
    // Strawberry.
    final sb = Offset(cx + w * 0.20, topY - w * 0.06);
    c.drawPath(
      Path()
        ..moveTo(sb.dx, sb.dy - w * 0.05)
        ..quadraticBezierTo(
          sb.dx + w * 0.055,
          sb.dy - w * 0.02,
          sb.dx,
          sb.dy + w * 0.06,
        )
        ..quadraticBezierTo(
          sb.dx - w * 0.055,
          sb.dy - w * 0.02,
          sb.dx,
          sb.dy - w * 0.05,
        )
        ..close(),
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.3, -0.4),
          colors: [Color(0xFFFF6155), Color(0xFFC42333)],
        ).createShader(Rect.fromCircle(center: sb, radius: w * 0.06)),
    );
    for (int i = 0; i < 4; i++) {
      c.save();
      c.translate(sb.dx, sb.dy - w * 0.045);
      c.rotate((i - 1.5) * 0.5);
      c.drawPath(
        Path()
          ..moveTo(0, 0)
          ..lineTo(-w * 0.012, -w * 0.03)
          ..lineTo(w * 0.012, -w * 0.03)
          ..close(),
        Paint()..color = const Color(0xFF4FA83C),
      );
      c.restore();
    }
  }

  // ── gelato ───────────────────────────────────────────────────────

  void _gelato(Canvas c, Size s) {
    final w = s.width;
    final cx = w / 2;

    // Waffle cone.
    final lTop = Offset(cx - w * 0.16, w * 0.46);
    final rTop = Offset(cx + w * 0.16, w * 0.46);
    final cone = Path()
      ..moveTo(lTop.dx, lTop.dy)
      ..lineTo(cx, w * 0.86)
      ..lineTo(rTop.dx, rTop.dy)
      ..quadraticBezierTo(cx, w * 0.52, lTop.dx, lTop.dy)
      ..close();
    c.drawPath(
      cone,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFE8B96A), Color(0xFFB87C33)],
        ).createShader(Rect.fromLTRB(lTop.dx, lTop.dy, rTop.dx, w * 0.86)),
    );
    c.save();
    c.clipPath(cone);
    final wf = Paint()
      ..color = const Color(0x33000000)
      ..strokeWidth = w * 0.006;
    for (int i = -6; i <= 6; i++) {
      c.drawLine(
        Offset(cx + i * w * 0.05, w * 0.40),
        Offset(cx + i * w * 0.05 + w * 0.20, w * 0.90),
        wf,
      );
      c.drawLine(
        Offset(cx + i * w * 0.05, w * 0.40),
        Offset(cx + i * w * 0.05 - w * 0.20, w * 0.90),
        wf,
      );
    }
    c.restore();

    // Three scoops + accent.
    _sphere(c, Offset(cx, w * 0.46), w * 0.18, [
      food.colorA,
      const Color(0xFFE85C8A),
    ]);
    _sphere(c, Offset(cx - w * 0.10, w * 0.36), w * 0.145, const [
      Color(0xFFCFE39A),
      Color(0xFF8FB85A),
    ]);
    _sphere(c, Offset(cx + w * 0.09, w * 0.30), w * 0.135, const [
      Color(0xFFFFF3D6),
      Color(0xFFE9CF9A),
    ]);
    _sphere(c, Offset(cx - w * 0.02, w * 0.20), w * 0.115, [
      food.colorB,
      const Color(0xFF6A4AC0),
    ]);
    // Melt drips over the rim.
    for (final dx in const [-0.12, 0.10]) {
      c.drawCircle(
        Offset(cx + w * dx, w * 0.50),
        w * 0.03,
        Paint()..color = food.colorA.withValues(alpha: 0.9),
      );
    }
    // Amarena cherry.
    _sphere(c, Offset(cx - w * 0.02, w * 0.10), w * 0.045, const [
      Color(0xFFFF5566),
      Color(0xFFB0202F),
    ]);
    c.drawLine(
      Offset(cx - w * 0.02, w * 0.06),
      Offset(cx + w * 0.02, w * 0.0),
      Paint()
        ..color = const Color(0xFF6B4A2A)
        ..strokeWidth = w * 0.01
        ..strokeCap = StrokeCap.round,
    );
  }
}
