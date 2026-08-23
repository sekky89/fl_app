import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;
import 'package:design_system/widgetbook_catalog.dart' as design_system_catalog;

import 'package:widgetbook_catalog/src/app.directories.g.dart';

@widgetbook.App()
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final lightVariantTheme = WidgetbookTheme(name: 'Light variant', data: ds.AppTheme.lightVariant());
    return Widgetbook.material(
      directories: aggregateCatalogDirectories,
      addons: [
        ViewportAddon([
          IosViewports.iPhone13,
          ...Viewports.all.where((viewport) => viewport.name != IosViewports.iPhone13.name),
        ]),
        LocalizationAddon(
          locales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          initialLocale: const Locale('ja'),
        ),
        MaterialThemeAddon(
          themes: [
            WidgetbookTheme(name: 'Light', data: ds.AppTheme.light()),
            lightVariantTheme,
            WidgetbookTheme(name: 'Dark', data: ds.AppTheme.dark()),
          ],
          initialTheme: lightVariantTheme,
        ),
        TextScaleAddon(min: 1, max: 3, divisions: 4),
        AlignmentAddon(),
        InspectorAddon(),
      ],
      lightTheme: ds.AppTheme.light(),
      darkTheme: ds.AppTheme.dark(),
      header: const Text('Application Catalog', style: TextStyle(fontWeight: FontWeight.w700)),
      headerPadding: const EdgeInsets.all(16),
    );
  }
}

List<WidgetbookNode> get appScreenCatalogDirectories => directories;

List<WidgetbookNode> get aggregateCatalogDirectories => [
  WidgetbookCategory(
    name: 'App Screens',
    children: appScreenCatalogDirectories
        .where((node) => node.name == 'App Screens')
        .expand((node) => node.children!)
        .toList(),
  ),
  WidgetbookCategory(name: 'Design System', children: designSystemCatalogDirectories),
];

List<WidgetbookNode> get designSystemCatalogDirectories => design_system_catalog.directories;
