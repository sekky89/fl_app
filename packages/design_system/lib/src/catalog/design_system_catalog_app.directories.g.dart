// dart format width=80
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AppGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:design_system/src/catalog/material_components/material_actions_catalog_page.dart'
    as _design_system_src_catalog_material_components_material_actions_catalog_page;
import 'package:design_system/src/catalog/material_components/material_components_overview_page.dart'
    as _design_system_src_catalog_material_components_material_components_overview_page;
import 'package:design_system/src/catalog/material_components/material_content_data_catalog_page.dart'
    as _design_system_src_catalog_material_components_material_content_data_catalog_page;
import 'package:design_system/src/catalog/material_components/material_feedback_catalog_page.dart'
    as _design_system_src_catalog_material_components_material_feedback_catalog_page;
import 'package:design_system/src/catalog/material_components/material_navigation_catalog_page.dart'
    as _design_system_src_catalog_material_components_material_navigation_catalog_page;
import 'package:design_system/src/catalog/material_components/material_screen_patterns_catalog.dart'
    as _design_system_src_catalog_material_components_material_screen_patterns_catalog;
import 'package:design_system/src/catalog/material_components/material_selection_input_catalog_page.dart'
    as _design_system_src_catalog_material_components_material_selection_input_catalog_page;
import 'package:design_system/src/catalog/material_components/material_utility_catalog_page.dart'
    as _design_system_src_catalog_material_components_material_utility_catalog_page;
import 'package:design_system/src/foundations/app_tokens.dart'
    as _design_system_src_foundations_app_tokens;
import 'package:design_system/src/widgets/app_bar_title.dart'
    as _design_system_src_widgets_app_bar_title;
import 'package:design_system/src/widgets/app_blocking_overlay.dart'
    as _design_system_src_widgets_app_blocking_overlay;
import 'package:design_system/src/widgets/app_button.dart'
    as _design_system_src_widgets_app_button;
import 'package:design_system/src/widgets/app_choice_chip.dart'
    as _design_system_src_widgets_app_choice_chip;
import 'package:design_system/src/widgets/app_confirm_dialog.dart'
    as _design_system_src_widgets_app_confirm_dialog;
import 'package:design_system/src/widgets/app_feedback_surfaces.dart'
    as _design_system_src_widgets_app_feedback_surfaces;
import 'package:design_system/src/widgets/app_icon_button.dart'
    as _design_system_src_widgets_app_icon_button;
import 'package:design_system/src/widgets/app_list_tile.dart'
    as _design_system_src_widgets_app_list_tile;
import 'package:design_system/src/widgets/app_loading_indicator.dart'
    as _design_system_src_widgets_app_loading_indicator;
import 'package:design_system/src/widgets/app_progress_indicator.dart'
    as _design_system_src_widgets_app_progress_indicator;
import 'package:design_system/src/widgets/app_state_card.dart'
    as _design_system_src_widgets_app_state_card;
import 'package:widgetbook/widgetbook.dart' as _widgetbook;

final directories = <_widgetbook.WidgetbookNode>[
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
                    _design_system_src_catalog_material_components_material_actions_catalog_page
                        .materialActionsOverview,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'MaterialComponentsCatalogPage',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Overview',
                builder:
                    _design_system_src_catalog_material_components_material_components_overview_page
                        .materialComponentsOverview,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'MaterialContentDataCatalogPage',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Overview',
                builder:
                    _design_system_src_catalog_material_components_material_content_data_catalog_page
                        .materialContentDataOverview,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'MaterialFeedbackCatalogPage',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Overview',
                builder:
                    _design_system_src_catalog_material_components_material_feedback_catalog_page
                        .materialFeedbackOverview,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'MaterialNavigationCatalogPage',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Overview',
                builder:
                    _design_system_src_catalog_material_components_material_navigation_catalog_page
                        .materialNavigationOverview,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'MaterialSelectionInputCatalogPage',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Overview',
                builder:
                    _design_system_src_catalog_material_components_material_selection_input_catalog_page
                        .materialSelectionInputOverview,
              ),
            ],
          ),
          _widgetbook.WidgetbookComponent(
            name: 'MaterialUtilityCatalogPage',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Overview',
                builder:
                    _design_system_src_catalog_material_components_material_utility_catalog_page
                        .materialUtilityOverview,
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
                    _design_system_src_catalog_material_components_material_screen_patterns_catalog
                        .materialDetailsPattern,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Form',
                builder:
                    _design_system_src_catalog_material_components_material_screen_patterns_catalog
                        .materialFormPattern,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'List and search',
                builder:
                    _design_system_src_catalog_material_components_material_screen_patterns_catalog
                        .materialListAndSearchPattern,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'List, tabs and search',
                builder:
                    _design_system_src_catalog_material_components_material_screen_patterns_catalog
                        .materialTabbedListAndSearchPattern,
              ),
            ],
          ),
        ],
      ),
    ],
  ),
  _widgetbook.WidgetbookFolder(
    name: 'foundations',
    children: [
      _widgetbook.WidgetbookComponent(
        name: 'ColorPaletteCatalogSpecimen',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Semantic palette',
            builder:
                _design_system_src_foundations_app_tokens.colorPaletteUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'TokenScaleCatalogSpecimen',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Token scale',
            builder:
                _design_system_src_foundations_app_tokens.tokenScaleUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'TypographyCatalogSpecimen',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Material type scale',
            builder:
                _design_system_src_foundations_app_tokens.typographyUseCase,
          ),
        ],
      ),
    ],
  ),
  _widgetbook.WidgetbookFolder(
    name: 'widgets',
    children: [
      _widgetbook.WidgetbookComponent(
        name: 'AppBarTitle',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Default',
            builder:
                _design_system_src_widgets_app_bar_title.appBarTitleDefault,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'BlockingOverlay',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Actions',
            builder: _design_system_src_widgets_app_blocking_overlay
                .appBlockingOverlayUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'BottomSheetCatalogLauncher',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Safe-area sheet',
            builder: _design_system_src_widgets_app_feedback_surfaces
                .bottomSheetUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'Button',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Playground',
            builder: _design_system_src_widgets_app_button.appButtonPlayground,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'ChoiceChip',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Single selection',
            builder:
                _design_system_src_widgets_app_choice_chip.appChoiceChipUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'ConfirmDialog',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Destructive confirmation',
            builder: _design_system_src_widgets_app_confirm_dialog
                .appConfirmDialogUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'IconButton',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Playground',
            builder: _design_system_src_widgets_app_icon_button
                .appIconButtonPlayground,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'ListTile',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Default',
            builder: _design_system_src_widgets_app_list_tile.listTileDefault,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'LoadingIndicator',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Progress',
            builder: _design_system_src_widgets_app_loading_indicator
                .appLoadingIndicatorUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'ProgressIndicator',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Progress',
            builder: _design_system_src_widgets_app_progress_indicator
                .appProgressIndicatorUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'SnackbarCatalogLauncher',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Live region message',
            builder: _design_system_src_widgets_app_feedback_surfaces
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
                _design_system_src_widgets_app_state_card.appStateCardUseCase,
          ),
        ],
      ),
    ],
  ),
];
