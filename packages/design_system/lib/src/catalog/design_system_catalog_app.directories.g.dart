// dart format width=80
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AppGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:design_system/src/catalog/generated/catalog_use_cases.g.dart'
    as _design_system_src_catalog_generated_catalog_use_cases_g;
import 'package:design_system/src/catalog/manual_catalog_use_cases.dart'
    as _design_system_src_catalog_manual_catalog_use_cases;
import 'package:widgetbook/widgetbook.dart' as _widgetbook;

final directories = <_widgetbook.WidgetbookNode>[
  _widgetbook.WidgetbookCategory(
    name: 'Components',
    children: [
      _widgetbook.WidgetbookFolder(
        name: 'Feedback',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'AppBlockingOverlay',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Actions',
                builder: _design_system_src_catalog_manual_catalog_use_cases
                    .blockingOverlayCatalogUseCase,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppConfirmDialog',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Destructive confirmation',
                builder: _design_system_src_catalog_manual_catalog_use_cases
                    .confirmDialogCatalogUseCase,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppLoadingIndicator',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Progress',
                builder: _design_system_src_catalog_manual_catalog_use_cases
                    .loadingIndicatorCatalogUseCase,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'AppStateCard',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Empty or error',
                builder: _design_system_src_catalog_manual_catalog_use_cases
                    .stateCardCatalogUseCase,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'BottomSheetCatalogLauncher',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Safe-area sheet',
                builder: _design_system_src_catalog_manual_catalog_use_cases
                    .bottomSheetCatalogUseCase,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'SnackbarCatalogLauncher',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Live region message',
                builder: _design_system_src_catalog_manual_catalog_use_cases
                    .snackbarCatalogUseCase,
              ),
            ],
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
            builder: _design_system_src_catalog_manual_catalog_use_cases
                .colorPaletteCatalogUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'TokenScaleCatalogSpecimen',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Token scale',
            builder: _design_system_src_catalog_manual_catalog_use_cases
                .tokenScaleCatalogUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'TypographyCatalogSpecimen',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Material type scale',
            builder: _design_system_src_catalog_manual_catalog_use_cases
                .typographyCatalogUseCase,
          ),
        ],
      ),
    ],
  ),
  _widgetbook.WidgetbookFolder(
    name: 'widgets',
    children: [
      _widgetbook.WidgetbookComponent(
        name: 'AppButton',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Playground',
            builder: _design_system_src_catalog_generated_catalog_use_cases_g
                .appButtonPlayground,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppIconButton',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Playground',
            builder: _design_system_src_catalog_generated_catalog_use_cases_g
                .appIconButtonPlayground,
          ),
        ],
      ),
    ],
  ),
];
