import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_tokens.dart';

/// Creates the application Material themes from one seed color.
abstract final class AppTheme {
  static const _brandSeed = Color(0xFF006B68);

  static ThemeData light({Color seedColor = _brandSeed}) {
    return _build(seedColor: seedColor, brightness: Brightness.light);
  }

  static ThemeData dark({Color seedColor = _brandSeed}) {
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
      scaffoldBackgroundColor: colorScheme.surfaceContainerLowest,
      extensions: <ThemeExtension<dynamic>>[
        AppColors(
          success: isDark ? const Color(0xFF8DD8AC) : const Color(0xFF2E6B4F),
          onSuccess: isDark ? const Color(0xFF003921) : Colors.white,
          warning: isDark ? const Color(0xFFF4C06A) : const Color(0xFF8A5A00),
          onWarning: isDark ? const Color(0xFF432B00) : Colors.white,
        ),
      ],
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: colorScheme.surfaceTint,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerLow,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
      ),
      dividerTheme: DividerThemeData(color: colorScheme.outlineVariant),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surfaceContainer,
        indicatorColor: colorScheme.primaryContainer,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadii.medium)),
        ),
      ),
      textTheme: GoogleFonts.notoSansJpTextTheme(
        ThemeData(brightness: brightness).textTheme,
      ),
    );
  }
}
