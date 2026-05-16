import 'package:flutter/material.dart';

import '../../theme.dart';
import '../pressable.dart';

/// Pinned bottom action: a quiet "Continue browsing" while the order is
/// in progress, becoming a gradient "Back to menu" once [delivered].
class OrderBottomButton extends StatelessWidget {
  const OrderBottomButton({
    super.key,
    required this.delivered,
    required this.onTap,
  });

  final bool delivered;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.white10, width: 1)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 0),
      child: SafeArea(
        top: false,
        child: Pressable(
          scale: 0.97,
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 58,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              gradient: delivered
                  ? const LinearGradient(
                      colors: [AppColors.accent, AppColors.accentAlt],
                    )
                  : null,
              color: delivered ? null : AppColors.card,
              border: delivered
                  ? null
                  : Border.all(color: Colors.white12, width: 1),
            ),
            child: Text(
              delivered ? 'Back to menu' : 'Continue browsing',
              style: TextStyle(
                color: delivered ? Colors.white : AppColors.ink,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
