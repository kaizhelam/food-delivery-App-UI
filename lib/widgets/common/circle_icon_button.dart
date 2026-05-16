import 'package:flutter/material.dart';

import '../glass.dart' show GlassPanel;
import '../pressable.dart' show Pressable;

/// A frosted circular icon button (back, filters, etc.).
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.size = 46,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: SizedBox(
        width: size,
        height: size,
        child: GlassPanel(
          radius: 100,
          child: Center(child: Icon(icon, size: 20)),
        ),
      ),
    );
  }
}
