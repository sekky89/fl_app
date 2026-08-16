import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_choice_chip_theme.dart';
import 'app_layout_theme.dart';
import 'app_tokens.dart';

/// Creates the application Material themes from one seed color.
abstract final class AppTheme {
  static const _brandSeed = Color(0xFF006B68);
  static const _variantSeed = Color(0xFF381B20);

  static ThemeData light({Color seedColor = _brandSeed}) {
    return _build(seedColor: seedColor, brightness: Brightness.light);
  }

  /// A separately selectable theme that starts from [light].
  static ThemeData lightVariant({Color seedColor = _variantSeed}) {
    final theme = _build(
      seedColor: seedColor,
      brightness: Brightness.light,
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
      primaryColor: seedColor,
    );
    ButtonStyle buttonStyle(FontWeight fontWeight) => ButtonStyle(
      padding: const WidgetStatePropertyAll(EdgeInsets.fromLTRB(16, 6, 16, 10)),
      textStyle: WidgetStatePropertyAll(theme.textTheme.labelLarge?.copyWith(fontSize: 16, fontWeight: fontWeight)),
    );
    return theme.copyWith(
      colorScheme: theme.colorScheme.copyWith(
        secondaryContainer: theme.colorScheme.surfaceContainerHighest,
        onSecondaryContainer: theme.colorScheme.onSurface,
      ),
      extensions: [
        ...theme.extensions.values,
        AppChoiceChipThemeData(
          unselectedBackgroundColor: Colors.white,
          unselectedForegroundColor: theme.colorScheme.primary,
          selectedBackgroundColor: theme.colorScheme.primary,
          selectedForegroundColor: Colors.white,
          borderColor: theme.colorScheme.primary,
          disabledBackgroundColor: theme.colorScheme.onSurface.withValues(alpha: 0.12),
          disabledForegroundColor: theme.colorScheme.onSurface.withValues(alpha: 0.38),
        ),
        const AppLayoutThemeData(
          appBarTitlePadding: EdgeInsets.only(bottom: 2),
          appBarTitleSpacingWithLeading: 0,
          searchLeadingPadding: EdgeInsets.only(left: 8),
        ),
      ],
      appBarTheme: theme.appBarTheme.copyWith(
        actionsPadding: const EdgeInsetsDirectional.only(end: 16),
        actionsIconTheme: IconThemeData(color: theme.colorScheme.onSurface, size: 24),
        backgroundColor: theme.colorScheme.surfaceContainer,
        centerTitle: false,
        iconTheme: IconThemeData(color: theme.colorScheme.onSurface, size: 24),
        leadingWidth: 48,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onSurface, fontSize: 16),
        titleSpacing: 16,
        toolbarHeight: 40,
      ),
      chipTheme: theme.chipTheme.copyWith(
        labelPadding: const EdgeInsets.symmetric(horizontal: 4),
        labelStyle: theme.textTheme.labelMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w500),
        padding: const EdgeInsets.fromLTRB(4, 3, 4, 5),
        shape: const StadiumBorder(),
      ),
      filledButtonTheme: FilledButtonThemeData(style: buttonStyle(FontWeight.w500)),
      inputDecorationTheme: theme.inputDecorationTheme.copyWith(
        border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(999))),
      ),
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.all(16),
        minTileHeight: 0,
        minVerticalPadding: 0,
        titleTextStyle: theme.textTheme.bodyLarge?.copyWith(
          color: theme.colorScheme.onSurface,
          fontWeight: FontWeight.w500,
        ),
        subtitleTextStyle: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w500,
        ),
        tileColor: theme.colorScheme.surfaceContainerLowest,
        shape: Border(bottom: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.45), width: 0.5)),
      ),
      progressIndicatorTheme: theme.progressIndicatorTheme.copyWith(
        circularTrackColor: theme.colorScheme.onSurface.withValues(alpha: 0.12),
        strokeCap: StrokeCap.round,
        strokeWidth: 5,
      ),
      searchBarTheme: SearchBarThemeData(
        backgroundColor: WidgetStatePropertyAll(theme.colorScheme.surfaceContainerLowest),
        constraints: const BoxConstraints(minHeight: 48),
        elevation: const WidgetStatePropertyAll(0),
        hintStyle: WidgetStatePropertyAll(
          theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.38)),
        ),
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        side: WidgetStatePropertyAll(BorderSide(color: theme.colorScheme.outlineVariant)),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(style: buttonStyle(FontWeight.w400)),
      tabBarTheme: TabBarThemeData(
        dividerColor: theme.colorScheme.outlineVariant.withValues(alpha: 0.45),
        dividerHeight: 0.5,
        indicator: UnderlineTabIndicator(borderSide: BorderSide(width: 3, color: theme.colorScheme.primary)),
        labelStyle: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        unselectedLabelStyle: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500),
        unselectedLabelColor: theme.colorScheme.onSurface.withValues(alpha: 0.38),
      ),
    );
  }

  static ThemeData dark({Color seedColor = _brandSeed}) {
    return _build(seedColor: seedColor, brightness: Brightness.dark);
  }

  static ThemeData _build({
    required Color seedColor,
    required Brightness brightness,
    DynamicSchemeVariant dynamicSchemeVariant = DynamicSchemeVariant.tonalSpot,
    Color? primaryColor,
  }) {
    final generatedColorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
      dynamicSchemeVariant: dynamicSchemeVariant,
    );
    final colorScheme = primaryColor == null
        ? generatedColorScheme
        : generatedColorScheme.copyWith(
            primary: primaryColor,
            onPrimary: ThemeData.estimateBrightnessForColor(primaryColor) == Brightness.dark
                ? Colors.white
                : Colors.black,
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
        border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(AppRadii.medium))),
      ),
      textTheme: GoogleFonts.notoSansJpTextTheme(ThemeData(brightness: brightness).textTheme),
    );
  }
}
