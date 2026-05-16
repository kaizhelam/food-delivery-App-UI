import 'package:flutter/material.dart';

import '../../theme.dart';

/// Full-screen backdrop. Pass one colour for a flat fill, or several
/// for a top-to-bottom gradient.
///
/// ```dart
/// const AppBackground(colors: [Color(0xFF140E1C), AppColors.bg])
/// ```
class AppBackground extends StatelessWidget {
  const AppBackground({super.key, this.colors = const [AppColors.bg]});

  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.length == 1 ? colors.first : null,
        gradient: colors.length == 1
            ? null
            : LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: colors,
              ),
      ),
      child: const SizedBox.expand(),
    );
  }
}
