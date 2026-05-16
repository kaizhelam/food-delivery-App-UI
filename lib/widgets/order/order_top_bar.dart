import 'package:flutter/material.dart';

import '../../theme.dart';
import '../pressable.dart';

/// Order tracking top bar: a close button and the centred title.
class OrderTopBar extends StatelessWidget {
  const OrderTopBar({super.key, required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Row(
        children: [
          Pressable(
            onTap: onClose,
            child: Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.card,
              ),
              child: const Icon(Icons.close_rounded, size: 20),
            ),
          ),
          const Spacer(),
          const Text(
            'Order tracking',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const Spacer(),
          const SizedBox(width: 42),
        ],
      ),
    );
  }
}
