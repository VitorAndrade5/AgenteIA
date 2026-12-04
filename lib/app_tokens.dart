import 'package:flutter/material.dart';

class AppRadius {
  static const double sm = 4.0;
  static const double md = 8.0;
  static const double lg = 12.0;
  static const double pill = 50.0;
}

class AppColors {
  static const primary = Color(0xFF1565C0);
  static const onPrimary = Colors.white;
  static const secondary = Color(0xFF0D47A1);
  static const background = Color(0xFFF5F5F5);
  static const surface = Colors.white;
  static const error = Color(0xFFD32F2F);
  static const errorSoft = Color(0xFFFFEBEE);
  static const success = Color(0xFF388E3C);
  static const successSoft = Color(0xFFE8F5E9);
  static const warning = Color(0xFFF57C00);
  static const warningSoft = Color(0xFFFFF3E0);
  static const neutralSoft = Color(0xFFF5F5F5);
  static const textPrimary = Color(0xFF212121);
  static const textSecondary = Color(0xFF757575);
  static const textDisabled = Color(0xFF9E9E9E);
  static const disabledFill = Color(0xFFEEEEEE);
  static const border = Color(0xFFE0E0E0);
}

class AppTypography {
  static const title = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );
  
  static const body = TextStyle(
    fontSize: 16,
    color: AppColors.textPrimary,
  );

  static const label = TextStyle(
    fontSize: 14,
    color: AppColors.textSecondary,
  );

  static const button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static const caption = TextStyle(
    fontSize: 12,
  );
}

class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
}

class AppTheme {
  static ThemeData light() => ThemeData(
    useMaterial3: true,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      error: AppColors.error,
    ),
  );
}
