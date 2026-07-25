import 'package:design_system/design_system.dart';
import 'package:design_system_catalog/src/design_system_directories.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

class DesignSystemCatalogApp extends StatelessWidget {
  const DesignSystemCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      directories: buildDesignSystemDirectories(),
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
