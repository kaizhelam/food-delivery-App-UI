import 'package:flutter/material.dart';

import '../../theme.dart';

/// The big gradient "Place order" button (shows "Placing order…" and
/// is disabled while [placing]).
class PlaceOrderButton extends StatelessWidget {
  const PlaceOrderButton({
    super.key,
    required this.placing,
    required this.onTap,
  });

  final bool placing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: placing ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: 62,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          gradient: const LinearGradient(
            colors: [AppColors.accent, AppColors.accentAlt],
          ),
        ),
        child: Text(
          placing ? 'Placing order…' : 'Place order',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
