import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme.dart';
import '../pressable.dart';

/// A −  N  + pill. Controlled: it never holds state itself — it reports
/// the new quantity (min 1) through [onChanged].
class QtyStepper extends StatelessWidget {
  const QtyStepper({super.key, required this.qty, required this.onChanged});

  final int qty;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        children: [
          _btn(Icons.remove_rounded, () => onChanged(math.max(1, qty - 1))),
          SizedBox(
            width: 30,
            child: Center(
              child: Text(
                '$qty',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          _btn(Icons.add_rounded, () => onChanged(qty + 1)),
        ],
      ),
    );
  }

  Widget _btn(IconData icon, VoidCallback onTap) {
    return Pressable(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(5),
        width: 34,
        height: 34,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [AppColors.accent, AppColors.accentAlt],
          ),
        ),
        child: Icon(icon, size: 18, color: Colors.white),
      ),
    );
  }
}
