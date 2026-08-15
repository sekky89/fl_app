import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('light and dark themes install application color tokens', () {
    final light = AppTheme.light();
    final dark = AppTheme.dark();

    expect(light.brightness, Brightness.light);
    expect(dark.brightness, Brightness.dark);
    expect(light.extension<AppColors>(), isNotNull);
    expect(dark.extension<AppColors>(), isNotNull);
    expect(light.appColors.success, isNot(dark.appColors.success));
  });

  test('light variant adds flat full-width list tile dividers', () {
    final light = AppTheme.light();
    final variant = AppTheme.lightVariant();
    final border = variant.listTileTheme.shape! as Border;

    expect(variant.brightness, Brightness.light);
    expect(variant.colorScheme.primary, isNot(light.colorScheme.primary));
    expect(variant.colorScheme.primary, const Color(0xFF181C32));
    expect(variant.colorScheme.onPrimary, Colors.white);
    expect(light.appBarTheme.centerTitle, isNull);
    expect(variant.appBarTheme.centerTitle, isFalse);
    expect(variant.appBarTheme.backgroundColor, variant.colorScheme.surfaceContainer);
    expect(variant.appBarTheme.surfaceTintColor, Colors.transparent);
    expect(variant.appBarTheme.actionsPadding, const EdgeInsetsDirectional.only(end: 16));
    expect(variant.appBarTheme.toolbarHeight, 40);
    expect(variant.appBarTheme.leadingWidth, 48);
    expect(variant.appBarTheme.titleSpacing, 16);
    expect(variant.appBarTheme.iconTheme?.size, 24);
    expect(variant.appBarTheme.actionsIconTheme?.size, 24);
    expect(variant.appBarTheme.titleTextStyle?.fontSize, 16);
    final layout = variant.extension<AppLayoutThemeData>()!;
    expect(layout.appBarTitlePadding, const EdgeInsets.only(bottom: 2));
    expect(layout.appBarTitleSpacingWithLeading, 0);
    expect(layout.searchLeadingPadding, const EdgeInsets.only(left: 8));
    expect(light.extension<AppLayoutThemeData>(), isNull);
    expect(
      variant.appBarTheme.titleTextStyle,
      variant.textTheme.titleMedium?.copyWith(color: variant.colorScheme.onSurface, fontSize: 16),
    );
    expect(light.appBarTheme.backgroundColor, light.colorScheme.surface);
    expect(light.appBarTheme.surfaceTintColor, light.colorScheme.surfaceTint);
    expect(light.appBarTheme.toolbarHeight, isNull);
    expect(light.appBarTheme.actionsPadding, isNull);
    expect(light.appBarTheme.titleSpacing, isNull);
    expect(light.appBarTheme.titleTextStyle, isNull);
    expect(light.appBarTheme.iconTheme, isNull);
    final dark = AppTheme.dark();
    expect(dark.extension<AppLayoutThemeData>(), isNull);
    expect(dark.appBarTheme.centerTitle, isNull);
    expect(dark.appBarTheme.backgroundColor, dark.colorScheme.surface);
    expect(dark.appBarTheme.surfaceTintColor, dark.colorScheme.surfaceTint);
    expect(dark.appBarTheme.toolbarHeight, isNull);
    expect(dark.appBarTheme.actionsPadding, isNull);
    expect(dark.appBarTheme.titleSpacing, isNull);
    expect(dark.appBarTheme.titleTextStyle, isNull);
    expect(dark.appBarTheme.iconTheme, isNull);
    expect(light.listTileTheme.shape, isNull);
    expect(light.listTileTheme.contentPadding, isNull);
    expect(dark.listTileTheme.contentPadding, isNull);
    expect(variant.listTileTheme.contentPadding, const EdgeInsets.all(16));
    expect(variant.listTileTheme.minTileHeight, 0);
    expect(variant.listTileTheme.minVerticalPadding, 0);
    expect(light.listTileTheme.titleTextStyle, isNull);
    expect(light.listTileTheme.subtitleTextStyle, isNull);
    expect(dark.listTileTheme.titleTextStyle, isNull);
    expect(dark.listTileTheme.subtitleTextStyle, isNull);
    expect(variant.listTileTheme.titleTextStyle?.fontWeight, FontWeight.w500);
    expect(variant.listTileTheme.titleTextStyle?.color, variant.colorScheme.onSurface);
    expect(variant.listTileTheme.subtitleTextStyle?.fontWeight, FontWeight.w500);
    expect(variant.listTileTheme.subtitleTextStyle?.color, variant.colorScheme.onSurfaceVariant);
    expect(variant.listTileTheme.tileColor, variant.scaffoldBackgroundColor);
    expect(border.bottom.color, variant.colorScheme.outlineVariant.withValues(alpha: 0.45));
    expect(border.bottom.width, 0.5);
    expect(border.top.style, BorderStyle.none);
    expect(border.left.style, BorderStyle.none);
    expect(border.right.style, BorderStyle.none);
  });

  test('light variant makes search bars flat', () {
    final light = AppTheme.light();
    final variant = AppTheme.lightVariant();
    const states = <WidgetState>{};

    expect(light.searchBarTheme.elevation, isNull);
    expect(light.searchBarTheme.constraints, isNull);
    expect(light.searchBarTheme.overlayColor, isNull);
    expect(light.searchBarTheme.hintStyle, isNull);
    expect(AppTheme.dark().searchBarTheme.hintStyle, isNull);
    expect(variant.searchBarTheme.constraints?.minHeight, 48);
    expect(variant.searchBarTheme.elevation?.resolve(states), 0);
    expect(variant.searchBarTheme.overlayColor?.resolve({WidgetState.focused}), Colors.transparent);
    expect(variant.searchBarTheme.overlayColor?.resolve({WidgetState.pressed}), Colors.transparent);
    expect(variant.searchBarTheme.backgroundColor?.resolve(states), variant.scaffoldBackgroundColor);
    expect(variant.searchBarTheme.side?.resolve(states), BorderSide(color: variant.colorScheme.outlineVariant));
    expect(
      variant.searchBarTheme.hintStyle?.resolve(states)?.color,
      variant.colorScheme.onSurface.withValues(alpha: 0.38),
    );
  });

  test('light variant gives text fields pill-shaped ends', () {
    final light = AppTheme.light();
    final variant = AppTheme.lightVariant();
    final lightBorder = light.inputDecorationTheme.border! as OutlineInputBorder;
    final variantBorder = variant.inputDecorationTheme.border! as OutlineInputBorder;

    expect(lightBorder.borderRadius.topLeft.x, AppRadii.medium);
    expect(variantBorder.borderRadius.topLeft.x, 999);
  });

  test('light variant gives chips pill-shaped ends and label typography', () {
    final light = AppTheme.light();
    final dark = AppTheme.dark();
    final variant = AppTheme.lightVariant();

    expect(light.chipTheme.shape, isNot(isA<StadiumBorder>()));
    expect(light.chipTheme.labelStyle, isNull);
    expect(light.chipTheme.labelPadding, isNull);
    expect(light.chipTheme.padding, isNull);
    expect(dark.chipTheme.labelStyle, isNull);
    expect(dark.chipTheme.labelPadding, isNull);
    expect(dark.chipTheme.padding, isNull);
    expect(variant.chipTheme.shape, isA<StadiumBorder>());
    expect(variant.chipTheme.labelPadding, const EdgeInsets.symmetric(horizontal: 4));
    expect(variant.chipTheme.padding, const EdgeInsets.fromLTRB(4, 3, 4, 5));
    expect(
      variant.chipTheme.labelStyle,
      variant.textTheme.labelMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w500),
    );
    expect(variant.chipTheme.labelStyle?.fontSize, 12);
    expect(variant.chipTheme.labelStyle?.fontWeight, FontWeight.w500);
  });

  test('light variant gives circular progress a disabled track', () {
    final light = AppTheme.light();
    final dark = AppTheme.dark();
    final variant = AppTheme.lightVariant();

    expect(light.progressIndicatorTheme.strokeWidth, isNull);
    expect(light.progressIndicatorTheme.circularTrackColor, isNull);
    expect(dark.progressIndicatorTheme.strokeWidth, isNull);
    expect(dark.progressIndicatorTheme.circularTrackColor, isNull);
    expect(variant.progressIndicatorTheme.strokeWidth, 5);
    expect(variant.progressIndicatorTheme.circularTrackColor, variant.colorScheme.onSurface.withValues(alpha: 0.12));
    expect(variant.progressIndicatorTheme.strokeCap, StrokeCap.round);
  });

  test('light variant emphasizes only the selected tab label', () {
    final light = AppTheme.light();
    final variant = AppTheme.lightVariant();

    expect(light.tabBarTheme.labelStyle, isNull);
    expect(light.tabBarTheme.dividerColor, isNull);
    expect(light.tabBarTheme.dividerHeight, isNull);
    expect(variant.tabBarTheme.dividerColor, variant.colorScheme.outlineVariant.withValues(alpha: 0.45));
    expect(variant.tabBarTheme.dividerHeight, 0.5);
    final indicator = variant.tabBarTheme.indicator! as UnderlineTabIndicator;
    expect(indicator.borderSide.width, 3);
    expect(indicator.borderSide.color, variant.colorScheme.primary);
    expect(variant.tabBarTheme.labelStyle?.fontWeight, FontWeight.w700);
    expect(variant.tabBarTheme.unselectedLabelStyle?.fontWeight, FontWeight.w500);
    expect(variant.tabBarTheme.unselectedLabelColor, variant.colorScheme.onSurface.withValues(alpha: 0.38));
  });

  test('light variant assigns button label weights by emphasis', () {
    final light = AppTheme.light();
    final dark = AppTheme.dark();
    final variant = AppTheme.lightVariant();
    const states = <WidgetState>{};

    expect(light.filledButtonTheme.style, isNull);
    expect(light.outlinedButtonTheme.style, isNull);
    expect(dark.filledButtonTheme.style, isNull);
    expect(dark.outlinedButtonTheme.style, isNull);
    expect(variant.filledButtonTheme.style?.textStyle?.resolve(states)?.fontWeight, FontWeight.w500);
    expect(variant.filledButtonTheme.style?.textStyle?.resolve(states)?.fontSize, 16);
    expect(variant.filledButtonTheme.style?.padding?.resolve(states), const EdgeInsets.fromLTRB(16, 6, 16, 10));
    expect(variant.outlinedButtonTheme.style?.textStyle?.resolve(states)?.fontWeight, FontWeight.w400);
    expect(variant.outlinedButtonTheme.style?.textStyle?.resolve(states)?.fontSize, 16);
    expect(variant.outlinedButtonTheme.style?.padding?.resolve(states), const EdgeInsets.fromLTRB(16, 6, 16, 10));
    expect(variant.colorScheme.secondaryContainer, variant.colorScheme.surfaceContainerHighest);
    expect(variant.colorScheme.onSecondaryContainer, variant.colorScheme.onSurface);
  });

  test('font theme preserves brightness-aware text colors', () {
    final light = AppTheme.light();
    final dark = AppTheme.dark();
    final variant = AppTheme.lightVariant();
    final lightBase = ThemeData(brightness: Brightness.light).textTheme;
    final darkBase = ThemeData(brightness: Brightness.dark).textTheme;

    expect(light.textTheme.bodyMedium?.color, lightBase.bodyMedium?.color);
    expect(dark.textTheme.bodyMedium?.color, darkBase.bodyMedium?.color);
    expect(light.textTheme.bodyMedium?.fontFamily, contains('NotoSansJP'));
    expect(dark.textTheme.bodyMedium?.fontFamily, contains('NotoSansJP'));
    expect(variant.textTheme.bodyMedium?.fontFamily, contains('NotoSansJP'));
  });

  test('component theme colors follow a custom seed', () {
    final teal = AppTheme.light(seedColor: Colors.teal);
    final orange = AppTheme.light(seedColor: Colors.deepOrange);

    expect(teal.colorScheme.primary, isNot(orange.colorScheme.primary));
    expect(teal.cardTheme.color, teal.colorScheme.surfaceContainerLow);
    expect(orange.cardTheme.color, orange.colorScheme.surfaceContainerLow);
    expect(teal.navigationBarTheme.indicatorColor, teal.colorScheme.primaryContainer);
    expect(orange.navigationBarTheme.indicatorColor, orange.colorScheme.primaryContainer);
  });
}
