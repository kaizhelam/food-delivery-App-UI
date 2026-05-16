import 'package:flutter/material.dart';

import '../../theme.dart';

/// "Your order" title + items/ETA subtitle, with a close button.
class CheckoutHeader extends StatelessWidget {
  const CheckoutHeader({
    super.key,
    required this.itemCount,
    required this.etaMinutes,
    required this.onClose,
  });

  final int itemCount;
  final int etaMinutes;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your order',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 3),
              Text(
                '$itemCount ${itemCount == 1 ? 'item' : 'items'} · ready in ~$etaMinutes min',
                style: const TextStyle(color: AppColors.inkSoft, fontSize: 13),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: onClose,
          child: Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.card,
            ),
            child: const Icon(Icons.close_rounded, size: 18),
          ),
        ),
      ],
    );
  }
}
