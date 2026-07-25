// dart format width=80
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AppGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:design_system/src/foundations/app_tokens.dart'
    as _design_system_src_foundations_app_tokens;
import 'package:design_system/src/widgets/app_blocking_overlay.dart'
    as _design_system_src_widgets_app_blocking_overlay;
import 'package:design_system/src/widgets/app_button.dart'
    as _design_system_src_widgets_app_button;
import 'package:design_system/src/widgets/app_confirm_dialog.dart'
    as _design_system_src_widgets_app_confirm_dialog;
import 'package:design_system/src/widgets/app_feedback_surfaces.dart'
    as _design_system_src_widgets_app_feedback_surfaces;
import 'package:design_system/src/widgets/app_icon_button.dart'
    as _design_system_src_widgets_app_icon_button;
import 'package:design_system/src/widgets/app_loading_indicator.dart'
    as _design_system_src_widgets_app_loading_indicator;
import 'package:design_system/src/widgets/app_state_card.dart'
    as _design_system_src_widgets_app_state_card;
import 'package:widgetbook/widgetbook.dart' as _widgetbook;

final directories = <_widgetbook.WidgetbookNode>[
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
        name: 'AppBlockingOverlay',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Actions',
            builder: _design_system_src_widgets_app_blocking_overlay
                .appBlockingOverlayUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppButton',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Playground',
            builder: _design_system_src_widgets_app_button.appButtonPlayground,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppConfirmDialog',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Destructive confirmation',
            builder: _design_system_src_widgets_app_confirm_dialog
                .appConfirmDialogUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppIconButton',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Playground',
            builder: _design_system_src_widgets_app_icon_button
                .appIconButtonPlayground,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppLoadingIndicator',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Progress',
            builder: _design_system_src_widgets_app_loading_indicator
                .appLoadingIndicatorUseCase,
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppStateCard',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Empty or error',
            builder:
                _design_system_src_widgets_app_state_card.appStateCardUseCase,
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
        name: 'SnackbarCatalogLauncher',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Live region message',
            builder: _design_system_src_widgets_app_feedback_surfaces
                .snackbarUseCase,
          ),
        ],
      ),
    ],
  ),
];
