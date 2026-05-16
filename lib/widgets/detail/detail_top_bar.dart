import 'package:flutter/material.dart';

import '../cart_button.dart';
import '../common/circle_icon_button.dart';
import 'favorite_button.dart';

/// Detail screen top bar: back button on the left, favourite + cart on
/// the right. Pass [cartKey] so the fly-to-cart animation can find the
/// cart icon.
class DetailTopBar extends StatelessWidget {
  const DetailTopBar({
    super.key,
    required this.cartKey,
    required this.onBack,
  });

  final GlobalKey cartKey;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          CircleIconButton(icon: Icons.arrow_back_rounded, onTap: onBack),
          const Spacer(),
          const FavoriteButton(),
          const SizedBox(width: 12),
          CartButton(key: cartKey),
        ],
      ),
    );
  }
}
