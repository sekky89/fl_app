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

  test('font theme preserves brightness-aware text colors', () {
    final light = AppTheme.light();
    final dark = AppTheme.dark();
    final lightBase = ThemeData(brightness: Brightness.light).textTheme;
    final darkBase = ThemeData(brightness: Brightness.dark).textTheme;

    expect(light.textTheme.bodyMedium?.color, lightBase.bodyMedium?.color);
    expect(dark.textTheme.bodyMedium?.color, darkBase.bodyMedium?.color);
    expect(light.textTheme.bodyMedium?.fontFamily, contains('NotoSansJP'));
    expect(dark.textTheme.bodyMedium?.fontFamily, contains('NotoSansJP'));
  });

  test('component theme colors follow a custom seed', () {
    final teal = AppTheme.light(seedColor: Colors.teal);
    final orange = AppTheme.light(seedColor: Colors.deepOrange);

    expect(teal.colorScheme.primary, isNot(orange.colorScheme.primary));
    expect(teal.cardTheme.color, teal.colorScheme.surfaceContainerLow);
    expect(orange.cardTheme.color, orange.colorScheme.surfaceContainerLow);
    expect(
      teal.navigationBarTheme.indicatorColor,
      teal.colorScheme.primaryContainer,
    );
    expect(
      orange.navigationBarTheme.indicatorColor,
      orange.colorScheme.primaryContainer,
    );
  });
}
