import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'design_system_catalog_app.directories.g.dart';

@widgetbook.App()
final class DesignSystemCatalog {}

List<WidgetbookNode> get designSystemCatalogDirectories => directories;
