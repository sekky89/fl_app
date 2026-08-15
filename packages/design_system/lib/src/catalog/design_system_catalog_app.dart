import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../foundations/app_theme.dart';
import 'design_system_catalog_app.directories.g.dart';

@widgetbook.App()
class DesignSystemCatalogApp extends StatelessWidget {
  const DesignSystemCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    final lightVariantTheme = WidgetbookTheme(
      name: 'Light variant',
      data: AppTheme.lightVariant(),
    );
    return Widgetbook.material(
      directories: designSystemCatalogDirectories,
      addons: [
        ViewportAddon([
          IosViewports.iPhone13,
          ...Viewports.all.where(
            (viewport) => viewport.name != IosViewports.iPhone13.name,
          ),
        ]),
        LocalizationAddon(
          locales: const [Locale('en'), Locale('ja')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          initialLocale: const Locale('ja'),
        ),
        MaterialThemeAddon(
          themes: [
            WidgetbookTheme(name: 'Light', data: AppTheme.light()),
            lightVariantTheme,
            WidgetbookTheme(name: 'Dark', data: AppTheme.dark()),
          ],
          initialTheme: lightVariantTheme,
        ),
        TextScaleAddon(min: 1, max: 3, divisions: 4),
        AlignmentAddon(),
        InspectorAddon(),
      ],
      lightTheme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      header: const Text(
        'Design System',
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
      headerPadding: const EdgeInsets.all(16),
    );
  }
}

List<WidgetbookNode> get designSystemCatalogDirectories => directories;
