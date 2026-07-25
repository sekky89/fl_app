import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../foundations/app_theme.dart';
import 'design_system_catalog_app.directories.g.dart';

@widgetbook.App()
class DesignSystemCatalogApp extends StatelessWidget {
  const DesignSystemCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      directories: designSystemCatalogDirectories,
      addons: [
        MaterialThemeAddon(
          themes: [
            WidgetbookTheme(name: 'Light', data: AppTheme.light()),
            WidgetbookTheme(name: 'Dark', data: AppTheme.dark()),
          ],
        ),
        ViewportAddon([
          IosViewports.iPhone13,
          AndroidViewports.onePlus8Pro,
          AndroidViewports.mediumTablet,
          MacosViewports.macbookPro,
        ]),
        TextScaleAddon(min: 1, max: 3, divisions: 4),
        AlignmentAddon(),
        InspectorAddon(),
      ],
      lightTheme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      header: const Text('FieldFlow Design System', style: TextStyle(fontWeight: FontWeight.w700)),
      headerPadding: const EdgeInsets.all(16),
    );
  }
}

List<WidgetbookNode> get designSystemCatalogDirectories => directories;
