import 'package:flutter/material.dart';

import '../../theme.dart';

/// A label + animated dollar value row (Subtotal / Delivery / Total).
class SummaryLine extends StatelessWidget {
  const SummaryLine({
    super.key,
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final double value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: emphasize ? 20 : 14,
      color: emphasize ? AppColors.ink : AppColors.inkSoft,
      fontWeight: emphasize ? FontWeight.w800 : FontWeight.w500,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: value),
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOut,
          builder: (_, v, _) => Text('\$${v.toStringAsFixed(2)}', style: style),
        ),
      ],
    );
  }
}
