import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Centralised palette for the cinematic dark "kitchen at night" look.
class AppColors {
  static const bg = Color(0xFF0B0710);
  static const bgElevated = Color(0xFF15101D);
  static const card = Color(0xFF1C1526);
  static const ink = Color(0xFFF6EFE9);
  static const inkSoft = Color(0xFF9C8FA6);
  static const accent = Color(0xFFFF7A3D);
  static const accentAlt = Color(0xFFFF3D6E);
}

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      secondary: AppColors.accentAlt,
      surface: AppColors.card,
    ),
  );

  // GoogleFonts gracefully falls back to the platform font when offline.
  return base.copyWith(
    textTheme: GoogleFonts.poppinsTextTheme(
      base.textTheme,
    ).apply(bodyColor: AppColors.ink, displayColor: AppColors.ink),
  );
}
