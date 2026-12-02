import 'package:flutter/material.dart';

// Culorile din designul Figma (varianta Fitness).
class AppColors {
  AppColors._();

  static const primary = Color(0xFF20C766); // verde
  static const dark = Color(0xFF101115); // aproape negru
  static const textGrey = Color(0xFF6E7787);
  static const iconGrey = Color(0xFF808A9B);
  static const border = Color(0xFFE6E8EC);
  static const surface = Color(0xFFF5F6F8);
  static const star = Color(0xFFFFB52E);
  static const notification = Color(0xFFFF4D4F);
  static const background = Colors.white;
}

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
    ),
  );
}
