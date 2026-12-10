import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFF0B1120);
  static const surface = Color(0xFF131C2E);
  static const surfaceHigh = Color(0xFF1B2740);
  static const border = Color(0xFF26334D);
  static const text = Color(0xFFE6EDF7);
  static const muted = Color(0xFF9AA8BF);
  static const accent = Color(0xFF38BDF8);
  static const accentAlt = Color(0xFF818CF8);
}

class Breakpoints {
  static const mobile = 720.0;
  static const content = 1120.0;
}

ThemeData buildTheme() {
  const base = TextStyle(fontFamily: 'Poppins', color: AppColors.text);
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    fontFamily: 'Poppins',
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      secondary: AppColors.accentAlt,
      surface: AppColors.surface,
      onSurface: AppColors.text,
    ),
    textTheme: TextTheme(
      displayLarge: base.copyWith(fontSize: 52, fontWeight: FontWeight.w700, height: 1.1),
      displaySmall: base.copyWith(fontSize: 34, fontWeight: FontWeight.w700, height: 1.15),
      headlineSmall: base.copyWith(fontSize: 22, fontWeight: FontWeight.w600),
      titleMedium: base.copyWith(fontSize: 17, fontWeight: FontWeight.w600),
      bodyLarge: base.copyWith(fontSize: 17, height: 1.6, color: AppColors.muted),
      bodyMedium: base.copyWith(fontSize: 15, height: 1.55, color: AppColors.muted),
      labelLarge: base.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
      labelSmall: base.copyWith(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.accent, letterSpacing: 1.4),
    ),
  );
}
