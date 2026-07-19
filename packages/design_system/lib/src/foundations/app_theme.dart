import 'package:flutter/material.dart';

import 'app_tokens.dart';

/// Creates the application Material themes from one seed color.
abstract final class AppTheme {
  static ThemeData light({Color seedColor = const Color(0xFF315DA8)}) {
    return _build(seedColor: seedColor, brightness: Brightness.light);
  }

  static ThemeData dark({Color seedColor = const Color(0xFF9DBBFF)}) {
    return _build(seedColor: seedColor, brightness: Brightness.dark);
  }

  static ThemeData _build({
    required Color seedColor,
    required Brightness brightness,
  }) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
    );
    final isDark = brightness == Brightness.dark;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      visualDensity: VisualDensity.standard,
      extensions: <ThemeExtension<dynamic>>[
        AppColors(
          success: isDark ? const Color(0xFF6DDB8B) : const Color(0xFF176B35),
          onSuccess: isDark ? const Color(0xFF003916) : Colors.white,
          warning: isDark ? const Color(0xFFFFC66D) : const Color(0xFF835500),
          onWarning: isDark ? const Color(0xFF432B00) : Colors.white,
        ),
      ],
      cardTheme: const CardThemeData(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadii.medium)),
        ),
      ),
    );
  }
}
