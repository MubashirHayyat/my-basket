import 'package:flutter/material.dart';

/// Application color scheme
class AppColors {
  AppColors._();

  // Primary Colors (Green/Eco theme)
  static const Color primaryGreen = Color(0xFF2E7D32);
  static const Color primaryGreenLight = Color(0xFF4CAF50);
  static const Color primaryGreenDark = Color(0xFF1B5E20);
  static const Color accentGreen = Color(0xFF66BB6A);
  static const Color ecoTeal = Color(0xFF26A69A);

  // Secondary Colors
  static const Color secondaryBlue = Color(0xFF1976D2);
  static const Color secondaryBlueLight = Color(0xFF42A5F5);

  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color greyLight = Color(0xFFE0E0E0);
  static const Color greyDark = Color(0xFF424242);

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFE53935);
  static const Color info = Color(0xFF2196F3);

  // Eco Score Colors
  static const Color ecoScoreExcellent = Color(0xFF4CAF50);
  static const Color ecoScoreGood = Color(0xFF8BC34A);
  static const Color ecoScoreFair = Color(0xFFFFC107);
  static const Color ecoScorePoor = Color(0xFFFF9800);
}

/// Light theme colors
class LightColors {
  LightColors._();

  static const Color background = Color(0xFFFAFAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF5F5F5);
  static const Color onBackground = Color(0xFF1C1B1F);
  static const Color onSurface = Color(0xFF1C1B1F);
  static const Color onSurfaceVariant = Color(0xFF49454F);
  static const Color outline = Color(0xFF79747E);
  static const Color shadow = Color(0x1A000000);
}

/// Dark theme colors
class DarkColors {
  DarkColors._();

  static const Color background = Color(0xFF121212);
  static const Color surface = Color(0xFF1E1E1E);
  static const Color surfaceVariant = Color(0xFF2C2C2C);
  static const Color onBackground = Color(0xFFE6E1E5);
  static const Color onSurface = Color(0xFFE6E1E5);
  static const Color onSurfaceVariant = Color(0xFFCAC4D0);
  static const Color outline = Color(0xFF938F99);
  static const Color shadow = Color(0x40000000);
}

