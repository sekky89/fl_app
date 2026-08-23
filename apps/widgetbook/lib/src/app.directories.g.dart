// dart format width=80
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AppGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:widgetbook/widgetbook.dart' as _widgetbook;
import 'package:widgetbook_catalog/src/screens/large_list_lab_screen_use_cases.dart'
    as _widgetbook_catalog_src_screens_large_list_lab_screen_use_cases;
import 'package:widgetbook_catalog/src/screens/tabbed_list_search_screen_use_cases.dart'
    as _widgetbook_catalog_src_screens_tabbed_list_search_screen_use_cases;

final directories = <_widgetbook.WidgetbookNode>[
  _widgetbook.WidgetbookCategory(
    name: 'App Screens',
    children: [
      _widgetbook.WidgetbookFolder(
        name: 'Large List Lab',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'LargeListLabScreen',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Loaded 3,000 records',
                builder:
                    _widgetbook_catalog_src_screens_large_list_lab_screen_use_cases
                        .largeListLabScreenLoadedUseCase,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'List, Tabs and Search',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'TabbedListSearchScreen',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Default',
                builder:
                    _widgetbook_catalog_src_screens_tabbed_list_search_screen_use_cases
                        .tabbedListSearchScreenDefaultUseCase,
              ),
            ],
          ),
        ],
      ),
    ],
  ),
];
