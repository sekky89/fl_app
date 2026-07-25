import 'dart:io';

import 'catalog_constructor_generator.dart';

void main() {
  CatalogConstructorGenerator(
    sourceDirectory: Directory('lib/src/widgets'),
    manualCatalogFile: File('lib/src/catalog/manual_catalog_use_cases.dart'),
    outputFile: File('lib/src/catalog/generated/catalog_use_cases.g.dart'),
  ).write();
}
