import 'package:flutter/material.dart';

import '../../theme.dart';

/// Full-screen confirmation flourish: an expanding ring + check mark,
/// then the confirmed message. Driven by [animation] (0 → 1).
class OrderSuccessOverlay extends StatelessWidget {
  const OrderSuccessOverlay({super.key, required this.animation});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, _) {
          final reveal = Curves.easeOutCubic.transform(
            animation.value.clamp(0.0, 1.0),
          );
          return Container(
            color: AppColors.bg.withValues(alpha: 0.92 * reveal),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 130,
                    height: 130,
                    child: CustomPaint(
                      painter: _CheckPainter(animation.value),
                    ),
                  ),
                  const SizedBox(height: 26),
                  Opacity(
                    opacity: reveal,
                    child: const Text(
                      'Order confirmed!',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Opacity(
                    opacity: reveal,
                    child: const Text(
                      'Your food is being prepared 🍳',
                      style: TextStyle(color: AppColors.inkSoft),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Draws an expanding ring then strokes a check mark.
class _CheckPainter extends CustomPainter {
  _CheckPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;

    final ringT = Curves.easeOutBack.transform((t / 0.55).clamp(0.0, 1.0));
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..shader = const LinearGradient(
        colors: [AppColors.accent, AppColors.accentAlt],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius * ringT, ring);

    final checkT = ((t - 0.45) / 0.55).clamp(0.0, 1.0);
    if (checkT <= 0) return;

    final p1 = Offset(size.width * 0.30, size.height * 0.52);
    final p2 = Offset(size.width * 0.44, size.height * 0.66);
    final p3 = Offset(size.width * 0.72, size.height * 0.36);

    final check = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = Colors.white;

    final path = Path()..moveTo(p1.dx, p1.dy);
    if (checkT < 0.5) {
      final f = checkT / 0.5;
      path.lineTo(p1.dx + (p2.dx - p1.dx) * f, p1.dy + (p2.dy - p1.dy) * f);
    } else {
      final f = (checkT - 0.5) / 0.5;
      path.lineTo(p2.dx, p2.dy);
      path.lineTo(p2.dx + (p3.dx - p2.dx) * f, p2.dy + (p3.dy - p2.dy) * f);
    }
    canvas.drawPath(path, check);
  }

  @override
  bool shouldRepaint(_CheckPainter old) => old.t != t;
}
