import 'package:flutter/material.dart';

import '../../theme.dart';
import '../cart_button.dart';
import '../glass.dart';
import '../pressable.dart';

/// Top of the home screen: delivery location, the headline, a filter
/// button and the live cart button.
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 6),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(
                      Icons.location_on_rounded,
                      size: 15,
                      color: AppColors.accent,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Deliver to · Home',
                      style: TextStyle(
                        color: AppColors.inkSoft,
                        fontSize: 13,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  'What are you\ncraving tonight?',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
          Pressable(
            child: const SizedBox(
              width: 48,
              height: 48,
              child: GlassPanel(
                radius: 100,
                child: Center(child: Icon(Icons.tune_rounded, size: 20)),
              ),
            ),
          ),
          const SizedBox(width: 12),
          const CartButton(),
        ],
      ),
    );
  }
}
