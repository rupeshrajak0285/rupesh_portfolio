import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static const body = 'DM Sans';
  static const heading = 'Space Grotesk';
  static const mono = 'JetBrains Mono';

  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    final textTheme = base.textTheme.apply(fontFamily: body, bodyColor: AppColors.textPrimary, displayColor: AppColors.textPrimary);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        onSurface: AppColors.textPrimary,
      ),
      textTheme: textTheme.copyWith(
        displayLarge: const TextStyle(
          fontFamily: heading,
          fontSize: 72,
          fontWeight: FontWeight.w700,
          height: 1.05,
          letterSpacing: -2,
          color: AppColors.textPrimary,
        ),
        displayMedium: const TextStyle(
          fontFamily: heading,
          fontSize: 48,
          fontWeight: FontWeight.w700,
          height: 1.1,
          letterSpacing: -1.5,
          color: AppColors.textPrimary,
        ),
        headlineMedium: const TextStyle(fontFamily: heading, fontSize: 28, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        titleLarge: const TextStyle(fontFamily: heading, fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        bodyLarge: const TextStyle(fontFamily: body, letterSpacing: 0, fontSize: 17, height: 1.65, color: AppColors.textSecondary),
        bodyMedium: const TextStyle(fontFamily: body, letterSpacing: 0, fontSize: 15, height: 1.65, color: AppColors.textSecondary),
      ),
      extensions: const [],
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.background,
        hintStyle: const TextStyle(color: AppColors.textMuted),
        labelStyle: const TextStyle(color: AppColors.textSecondary),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.borderStrong),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.surfaceElevated,
        contentTextStyle: TextStyle(color: AppColors.textPrimary),
      ),
    );
  }
}
