import 'package:design_system/src/foundations/app_choice_chip_theme.dart';
import 'package:design_system/src/foundations/app_layout_theme.dart';
import 'package:design_system/src/foundations/app_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Builds the independently owned custom light theme.
///
/// This implementation intentionally does not share its base theme builder
/// with the standard Light and Dark themes so it can be extracted later.
ThemeData buildLightVariantTheme({required Color seedColor}) {
  final theme = _buildBaseTheme(seedColor);
  WidgetStateProperty<Color?> hoverlessOverlay(Color color) => WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.pressed) || states.contains(WidgetState.focused)) {
      return color.withValues(alpha: 0.1);
    }
    if (states.contains(WidgetState.hovered)) {
      return Colors.transparent;
    }
    return null;
  });
  ButtonStyle buttonStyle(FontWeight fontWeight) => ButtonStyle(
    overlayColor: hoverlessOverlay(theme.colorScheme.onSurface),
    padding: const WidgetStatePropertyAll(EdgeInsets.fromLTRB(16, 6, 16, 10)),
    textStyle: WidgetStatePropertyAll(theme.textTheme.labelLarge?.copyWith(fontSize: 16, fontWeight: fontWeight)),
  );
  final overlayColor = hoverlessOverlay(theme.colorScheme.onSurface);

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
    checkboxTheme: theme.checkboxTheme.copyWith(overlayColor: overlayColor),
    chipTheme: theme.chipTheme.copyWith(
      labelPadding: const EdgeInsets.symmetric(horizontal: 4),
      labelStyle: theme.textTheme.labelMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w500),
      padding: const EdgeInsets.fromLTRB(4, 3, 4, 5),
      shape: const StadiumBorder(),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(style: ButtonStyle(overlayColor: overlayColor)),
    filledButtonTheme: FilledButtonThemeData(style: buttonStyle(FontWeight.w500)),
    floatingActionButtonTheme: theme.floatingActionButtonTheme.copyWith(
      hoverColor: Colors.transparent,
      hoverElevation: theme.floatingActionButtonTheme.elevation ?? 6,
    ),
    hoverColor: Colors.transparent,
    iconButtonTheme: IconButtonThemeData(style: ButtonStyle(overlayColor: overlayColor)),
    inputDecorationTheme: theme.inputDecorationTheme.copyWith(
      border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(999))),
    ),
    listTileTheme: ListTileThemeData(
      contentPadding: const EdgeInsets.all(16),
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
    menuButtonTheme: MenuButtonThemeData(style: ButtonStyle(overlayColor: overlayColor)),
    navigationBarTheme: theme.navigationBarTheme.copyWith(overlayColor: overlayColor),
    outlinedButtonTheme: OutlinedButtonThemeData(style: buttonStyle(FontWeight.w400)),
    progressIndicatorTheme: theme.progressIndicatorTheme.copyWith(
      circularTrackColor: theme.colorScheme.onSurface.withValues(alpha: 0.12),
      strokeCap: StrokeCap.round,
      strokeWidth: 5,
    ),
    radioTheme: theme.radioTheme.copyWith(overlayColor: overlayColor),
    searchBarTheme: SearchBarThemeData(
      backgroundColor: WidgetStatePropertyAll(theme.colorScheme.surfaceContainerLowest),
      constraints: const BoxConstraints(minHeight: 48),
      elevation: const WidgetStatePropertyAll(0),
      hintStyle: WidgetStatePropertyAll(
        theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.38)),
      ),
      overlayColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.pressed)
            ? theme.colorScheme.onSurface.withValues(alpha: 0.1)
            : Colors.transparent,
      ),
      side: WidgetStatePropertyAll(BorderSide(color: theme.colorScheme.outlineVariant)),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(style: ButtonStyle(overlayColor: overlayColor)),
    switchTheme: theme.switchTheme.copyWith(overlayColor: overlayColor),
    tabBarTheme: TabBarThemeData(
      dividerColor: theme.colorScheme.outlineVariant.withValues(alpha: 0.45),
      dividerHeight: 0.5,
      indicator: UnderlineTabIndicator(borderSide: BorderSide(width: 3, color: theme.colorScheme.primary)),
      labelStyle: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
      overlayColor: overlayColor,
      unselectedLabelStyle: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500),
      unselectedLabelColor: theme.colorScheme.onSurface.withValues(alpha: 0.38),
    ),
    textButtonTheme: TextButtonThemeData(style: ButtonStyle(overlayColor: overlayColor)),
  );
}

ThemeData _buildBaseTheme(Color seedColor) {
  final generatedColorScheme = ColorScheme.fromSeed(
    seedColor: seedColor,
    dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
  );
  final colorScheme = generatedColorScheme.copyWith(
    primary: seedColor,
    onPrimary: ThemeData.estimateBrightnessForColor(seedColor) == Brightness.dark ? Colors.white : Colors.black,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: colorScheme.surfaceContainerLowest,
    extensions: const <ThemeExtension<dynamic>>[
      AppColors(
        success: Color(0xFF2E6B4F),
        onSuccess: Colors.white,
        warning: Color(0xFF8A5A00),
        onWarning: Colors.white,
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
    // Use each platform's bundled system font. Runtime font downloads make
    // typography and layout depend on network availability, which is not an
    // acceptable production dependency for the offline-capable app shell.
    textTheme: ThemeData(brightness: Brightness.light).textTheme,
  );
}
