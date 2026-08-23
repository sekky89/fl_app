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
import 'package:widgetbook_catalog/src/design_system/design_system_use_cases.dart'
    as _widgetbook_catalog_src_design_system_design_system_use_cases;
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
  _widgetbook.WidgetbookCategory(
    name: 'Components',
    children: [
      _widgetbook.WidgetbookComponent(
        name: 'AppBarTitle',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Default',
            builder:
                _widgetbook_catalog_src_design_system_design_system_use_cases
                    .appBarTitleDefault,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'BlockingOverlay',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Actions',
            builder:
                _widgetbook_catalog_src_design_system_design_system_use_cases
                    .blockingOverlayUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'BottomSheetCatalogUseCase',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Safe-area sheet',
            builder:
                _widgetbook_catalog_src_design_system_design_system_use_cases
                    .bottomSheetUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'ChoiceChip',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Single selection',
            builder:
                _widgetbook_catalog_src_design_system_design_system_use_cases
                    .choiceChipUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'ConfirmDialog',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Destructive confirmation',
            builder:
                _widgetbook_catalog_src_design_system_design_system_use_cases
                    .confirmDialogUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'IconButton',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Playground',
            builder:
                _widgetbook_catalog_src_design_system_design_system_use_cases
                    .iconButtonUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'ListTile',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Default',
            builder:
                _widgetbook_catalog_src_design_system_design_system_use_cases
                    .listTileUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'LoadingIndicator',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Progress',
            builder:
                _widgetbook_catalog_src_design_system_design_system_use_cases
                    .loadingIndicatorUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'ProgressIndicator',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Progress',
            builder:
                _widgetbook_catalog_src_design_system_design_system_use_cases
                    .progressIndicatorUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'SnackbarCatalogUseCase',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Live region message',
            builder:
                _widgetbook_catalog_src_design_system_design_system_use_cases
                    .snackbarUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'StateCard',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Empty or error',
            builder:
                _widgetbook_catalog_src_design_system_design_system_use_cases
                    .stateCardUseCase,
          ),
        ],
      ),
    ],
  ),
  _widgetbook.WidgetbookCategory(
    name: 'Foundations',
    children: [
      _widgetbook.WidgetbookComponent(
        name: 'ColorPaletteCatalogSpecimen',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Semantic palette',
            builder:
                _widgetbook_catalog_src_design_system_design_system_use_cases
                    .colorPaletteUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'TokenScaleCatalogSpecimen',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Token scale',
            builder:
                _widgetbook_catalog_src_design_system_design_system_use_cases
                    .tokenScaleUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'TypographyCatalogSpecimen',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Material type scale',
            builder:
                _widgetbook_catalog_src_design_system_design_system_use_cases
                    .typographyUseCase,
          ),
        ],
      ),
    ],
  ),
  _widgetbook.WidgetbookCategory(
    name: 'Material',
    children: [
      _widgetbook.WidgetbookFolder(
        name: 'components',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'MaterialActionsCatalogPage',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Overview',
                builder:
                    _widgetbook_catalog_src_design_system_design_system_use_cases
                        .materialActionsUseCase,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'MaterialComponentsCatalogPage',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Overview',
                builder:
                    _widgetbook_catalog_src_design_system_design_system_use_cases
                        .materialComponentsUseCase,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'MaterialContentDataCatalogPage',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Overview',
                builder:
                    _widgetbook_catalog_src_design_system_design_system_use_cases
                        .materialContentDataUseCase,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'MaterialFeedbackCatalogPage',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Overview',
                builder:
                    _widgetbook_catalog_src_design_system_design_system_use_cases
                        .materialFeedbackUseCase,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'MaterialNavigationCatalogPage',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Overview',
                builder:
                    _widgetbook_catalog_src_design_system_design_system_use_cases
                        .materialNavigationUseCase,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'MaterialSelectionInputCatalogPage',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Overview',
                builder:
                    _widgetbook_catalog_src_design_system_design_system_use_cases
                        .materialSelectionInputUseCase,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'MaterialUtilityCatalogPage',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Overview',
                builder:
                    _widgetbook_catalog_src_design_system_design_system_use_cases
                        .materialUtilityUseCase,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'patterns',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'MaterialScreenPatternsCatalog',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Details',
                builder:
                    _widgetbook_catalog_src_design_system_design_system_use_cases
                        .materialDetailsPattern,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Form',
                builder:
                    _widgetbook_catalog_src_design_system_design_system_use_cases
                        .materialFormPattern,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'List and search',
                builder:
                    _widgetbook_catalog_src_design_system_design_system_use_cases
                        .materialListAndSearchPattern,
              ),
            ],
          ),
        ],
      ),
    ],
  ),
];
