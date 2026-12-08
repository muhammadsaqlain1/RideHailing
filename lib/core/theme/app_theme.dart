import 'package:flutter/material.dart';

/// Design tokens: colors, spacing, radii, typography. One source of truth.
abstract final class AppColors {
  static const primary = Color(0xFF0B6E4F);
  static const primaryDark = Color(0xFF074C37);
  static const ink = Color(0xFF101828);
  static const inkMuted = Color(0xFF667085);
  static const background = Color(0xFFF4F6F8);
  static const surface = Colors.white;
  static const border = Color(0xFFE4E7EC);
  static const success = Color(0xFF12B76A);
  static const warning = Color(0xFFF79009);
  static const error = Color(0xFFD92D20);
  static const info = Color(0xFF1570EF);
}

abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;
}

abstract final class AppRadius {
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 20.0;
}

abstract final class AppTypography {
  static const headline = TextStyle(
      fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.ink);
  static const title = TextStyle(
      fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.ink);
  static const body = TextStyle(fontSize: 15, color: AppColors.ink);
  static const caption = TextStyle(fontSize: 13, color: AppColors.inkMuted);
  static const price = TextStyle(
      fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.ink);
}

abstract final class AppTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      surface: AppColors.surface,
      error: AppColors.error,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: AppColors.border),
        ),
      ),
      textTheme: const TextTheme(
        headlineSmall: AppTypography.headline,
        titleMedium: AppTypography.title,
        bodyMedium: AppTypography.body,
        bodySmall: AppTypography.caption,
      ),
    );
  }
}
