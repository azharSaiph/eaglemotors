import 'package:flutter/material.dart';

/// Colours sampled from the mockup screenshots.
class AppColors {
  AppColors._();

  static const primary = Color(0xFF801020);
  static const primaryDark = Color(0xFF5C0B17);
  static const primaryLight = Color(0xFFF8E8EA);
  static const navy = Color(0xFF182840);
  static const muted = Color(0xFF6B7785);
  static const border = Color(0xFFDDE3EA);
  static const danger = Color(0xFFE53935);
}

class AppTheme {
  AppTheme._();

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          foregroundColor: AppColors.navy,
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith((_) => Colors.white),
          trackColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? AppColors.primary
                : AppColors.border,
          ),
        ),
      );

  static BoxDecoration cardDecoration({Color? color}) => BoxDecoration(
        color: color ?? Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      );
}
