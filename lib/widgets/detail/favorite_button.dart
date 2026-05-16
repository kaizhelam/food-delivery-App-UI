import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme.dart';
import '../glass.dart';
import '../pressable.dart';

/// Self-contained heart toggle — owns its own favourited state and
/// animates the icon swap.
class FavoriteButton extends StatefulWidget {
  const FavoriteButton({super.key});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  bool _fav = false;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: () {
        setState(() => _fav = !_fav);
        HapticFeedback.selectionClick();
      },
      child: SizedBox(
        width: 46,
        height: 46,
        child: GlassPanel(
          radius: 100,
          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
              child: Icon(
                _fav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                key: ValueKey(_fav),
                size: 20,
                color: _fav ? AppColors.accentAlt : AppColors.ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
