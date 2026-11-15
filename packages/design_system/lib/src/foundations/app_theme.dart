import 'package:design_system/src/foundations/app_light_variant_theme.dart';
import 'package:design_system/src/foundations/app_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Creates the standard application themes and exposes the custom light theme.
abstract final class AppTheme {
  static const _variantSeed = Color(0xFF381B20);

  /// Standard light Material theme with application semantic colors.
  static ThemeData light() => _withSemanticColors(ThemeData.light());

  /// Compatibility entry point for the separately owned custom theme.
  static ThemeData lightVariant({Color seedColor = _variantSeed}) {
    return buildLightVariantTheme(seedColor: seedColor);
  }

  /// Standard dark Material theme with application semantic colors.
  static ThemeData dark() => _withSemanticColors(ThemeData.dark());

  static ThemeData _withSemanticColors(ThemeData theme) {
    final isDark = theme.brightness == Brightness.dark;
    return theme.copyWith(
      extensions: [
        AppColors(
          success: isDark ? const Color(0xFF8DD8AC) : const Color(0xFF2E6B4F),
          onSuccess: isDark ? const Color(0xFF003921) : Colors.white,
          warning: isDark ? const Color(0xFFF4C06A) : const Color(0xFF8A5A00),
          onWarning: isDark ? const Color(0xFF432B00) : Colors.white,
        ),
      ],
    );
  }
}
