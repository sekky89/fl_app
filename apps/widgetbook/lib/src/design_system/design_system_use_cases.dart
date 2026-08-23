import 'dart:async';

import 'package:design_system/catalog_specimens.dart' as specimens;
import 'package:design_system/design_system.dart' as ds;
import 'package:flutter/material.dart' hide ChoiceChip, IconButton, ListTile, ProgressIndicator;
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'Semantic palette', type: specimens.ColorPaletteCatalogSpecimen, path: '[Foundations]')
Widget colorPaletteUseCase(BuildContext context) =>
    const SingleChildScrollView(child: specimens.ColorPaletteCatalogSpecimen());

@widgetbook.UseCase(name: 'Material type scale', type: specimens.TypographyCatalogSpecimen, path: '[Foundations]')
Widget typographyUseCase(BuildContext context) => SingleChildScrollView(
  child: specimens.TypographyCatalogSpecimen(
    sampleText: context.knobs.string(
      label: 'Sample text',
      initialValue: 'The quick brown fox jumps over the lazy dog.',
      maxLines: 3,
    ),
  ),
);

@widgetbook.UseCase(name: 'Token scale', type: specimens.TokenScaleCatalogSpecimen, path: '[Foundations]')
Widget tokenScaleUseCase(BuildContext context) =>
    const SingleChildScrollView(child: specimens.TokenScaleCatalogSpecimen());

@widgetbook.UseCase(name: 'Default', type: ds.AppBarTitle, path: '[Components]')
Widget appBarTitleDefault(BuildContext context) => Scaffold(
  appBar: AppBar(title: const ds.AppBarTitle(child: Text('Page title'))),
);

@widgetbook.UseCase(name: 'Actions', type: ds.BlockingOverlay, path: '[Components]')
Widget blockingOverlayUseCase(BuildContext context) {
  final hasSecondaryAction = context.knobs.boolean(label: 'Secondary action', initialValue: true);
  return ds.BlockingOverlay(
    semanticId: const ds.SemanticId('catalog.blocking-overlay'),
    title: context.knobs.string(label: 'Title', initialValue: 'Update required'),
    message: context.knobs.string(
      label: 'Message',
      initialValue: 'Install the latest version to continue.',
      maxLines: 4,
    ),
    primaryActionLabel: context.knobs.string(label: 'Primary action label', initialValue: 'Update'),
    onPrimaryAction: () {},
    primaryActionSemanticId: const ds.SemanticId('catalog.blocking-overlay.primary'),
    secondaryActionLabel: hasSecondaryAction
        ? context.knobs.string(label: 'Secondary action label', initialValue: 'Later')
        : null,
    onSecondaryAction: hasSecondaryAction ? () {} : null,
    secondaryActionSemanticId: hasSecondaryAction ? const ds.SemanticId('catalog.blocking-overlay.secondary') : null,
  );
}

@widgetbook.UseCase(name: 'Single selection', type: ds.ChoiceChip, path: '[Components]')
Widget choiceChipUseCase(BuildContext context) => const _ChoiceChipSpecimen();

@widgetbook.UseCase(name: 'Destructive confirmation', type: ds.ConfirmDialog, path: '[Components]')
Widget confirmDialogUseCase(BuildContext context) => _CatalogLauncher(
  label: context.knobs.string(label: 'Launcher label', initialValue: 'Open confirmation'),
  onPressed: (context) => unawaited(
    ds.showConfirmDialog(
      context: context,
      semanticId: const ds.SemanticId('catalog.dialog'),
      cancelSemanticId: const ds.SemanticId('catalog.dialog.cancel'),
      confirmSemanticId: const ds.SemanticId('catalog.dialog.confirm'),
      title: context.knobs.string(label: 'Title', initialValue: 'Discard changes?'),
      message: context.knobs.string(label: 'Message', initialValue: 'This action cannot be undone.', maxLines: 4),
      cancelLabel: context.knobs.string(label: 'Cancel label', initialValue: 'Cancel'),
      confirmLabel: context.knobs.string(label: 'Confirm label', initialValue: 'Discard'),
      isDestructive: context.knobs.boolean(label: 'Destructive', initialValue: true),
    ),
  ),
);

@widgetbook.UseCase(name: 'Live region message', type: SnackbarCatalogUseCase, path: '[Components]')
Widget snackbarUseCase(BuildContext context) {
  final message = context.knobs.string(label: 'Message', initialValue: 'The changes were saved.', maxLines: 4);
  return _CatalogLauncher(
    label: context.knobs.string(label: 'Launcher label', initialValue: 'Show snackbar'),
    onPressed: (context) =>
        ds.showSnackbar(context: context, semanticId: const ds.SemanticId('catalog.snackbar'), message: message),
  );
}

@widgetbook.UseCase(name: 'Safe-area sheet', type: BottomSheetCatalogUseCase, path: '[Components]')
Widget bottomSheetUseCase(BuildContext context) {
  final title = context.knobs.string(label: 'Title', initialValue: 'Sheet content');
  final message = context.knobs.string(
    label: 'Message',
    initialValue: 'Bottom sheets keep feature-specific behavior outside.',
    maxLines: 4,
  );
  return _CatalogLauncher(
    label: context.knobs.string(label: 'Launcher label', initialValue: 'Open bottom sheet'),
    onPressed: (context) => unawaited(
      ds.showBottomSheet<void>(
        context: context,
        semanticId: const ds.SemanticId('catalog.sheet'),
        builder: (_) => Padding(
          padding: const EdgeInsets.all(ds.AppSpacing.large),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: ds.AppSpacing.small),
              Text(message),
            ],
          ),
        ),
      ),
    ),
  );
}

abstract final class SnackbarCatalogUseCase {}

abstract final class BottomSheetCatalogUseCase {}

@widgetbook.UseCase(name: 'Playground', type: ds.IconButton, path: '[Components]')
Widget iconButtonUseCase(BuildContext context) => ds.IconButton(
  semanticId: const ds.SemanticId('catalog.app-icon-button'),
  tooltip: context.knobs.string(label: 'Tooltip', initialValue: 'Tooltip'),
  icon: const Icon(Icons.widgets_outlined),
  onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
);

@widgetbook.UseCase(name: 'Default', type: ds.ListTile, path: '[Components]')
Widget listTileUseCase(BuildContext context) => ds.ListTile(
  leading: const Icon(Icons.inventory_2_outlined),
  title: const Text('Item title'),
  subtitle: const Text('Supporting text'),
  trailing: const Icon(Icons.chevron_right),
  onTap: () {},
);

@widgetbook.UseCase(name: 'Progress', type: ds.LoadingIndicator, path: '[Components]')
Widget loadingIndicatorUseCase(BuildContext context) => ds.LoadingIndicator(
  semanticId: const ds.SemanticId('catalog.loading-indicator'),
  semanticsLabel: context.knobs.stringOrNull(label: 'Semantics label', initialValue: 'Loading'),
  size: context.knobs.double.slider(label: 'Size', initialValue: 24, min: 12, max: 96, divisions: 14),
  strokeWidth: context.knobs.double.slider(label: 'Stroke width', initialValue: 2.5, min: 0.5, max: 8, divisions: 15),
);

@widgetbook.UseCase(name: 'Progress', type: ds.ProgressIndicator, path: '[Components]')
Widget progressIndicatorUseCase(BuildContext context) => ds.ProgressIndicator(
  semanticId: const ds.SemanticId('catalog.progress-indicator'),
  percent: context.knobs.double.slider(label: 'Percent', initialValue: 42, min: 0, max: 100, divisions: 100).round(),
  semanticsLabel: 'Progress',
);

@widgetbook.UseCase(name: 'Empty or error', type: ds.StateCard, path: '[Components]')
Widget stateCardUseCase(BuildContext context) {
  final hasAction = context.knobs.boolean(label: 'Action', initialValue: true);
  return ds.StateCard(
    semanticId: const ds.SemanticId('catalog.state-card'),
    variant: context.knobs.object.dropdown<ds.StateCardVariant>(
      label: 'Variant',
      options: ds.StateCardVariant.values,
      initialOption: ds.StateCardVariant.empty,
    ),
    title: context.knobs.string(label: 'Title', initialValue: 'No items yet'),
    message: context.knobs.stringOrNull(label: 'Message', initialValue: 'Items will appear here after they are added.'),
    actionLabel: hasAction ? context.knobs.string(label: 'Action label', initialValue: 'Retry') : null,
    actionSemanticId: hasAction ? const ds.SemanticId('catalog.state-card.action') : null,
    onAction: hasAction ? () {} : null,
  );
}

@widgetbook.UseCase(name: 'Overview', type: specimens.MaterialActionsCatalogPage, path: '[Material]/components')
Widget materialActionsUseCase(BuildContext context) => specimens.materialActionsOverview(context);

@widgetbook.UseCase(name: 'Overview', type: specimens.MaterialComponentsCatalogPage, path: '[Material]/components')
Widget materialComponentsUseCase(BuildContext context) => specimens.materialComponentsOverview(context);

@widgetbook.UseCase(name: 'Overview', type: specimens.MaterialContentDataCatalogPage, path: '[Material]/components')
Widget materialContentDataUseCase(BuildContext context) => specimens.materialContentDataOverview(context);

@widgetbook.UseCase(name: 'Overview', type: specimens.MaterialFeedbackCatalogPage, path: '[Material]/components')
Widget materialFeedbackUseCase(BuildContext context) => specimens.materialFeedbackOverview(context);

@widgetbook.UseCase(name: 'Overview', type: specimens.MaterialNavigationCatalogPage, path: '[Material]/components')
Widget materialNavigationUseCase(BuildContext context) => specimens.materialNavigationOverview(context);

@widgetbook.UseCase(name: 'Overview', type: specimens.MaterialSelectionInputCatalogPage, path: '[Material]/components')
Widget materialSelectionInputUseCase(BuildContext context) => specimens.materialSelectionInputOverview(context);

@widgetbook.UseCase(name: 'Overview', type: specimens.MaterialUtilityCatalogPage, path: '[Material]/components')
Widget materialUtilityUseCase(BuildContext context) => specimens.materialUtilityOverview(context);

@widgetbook.UseCase(name: 'List and search', type: specimens.MaterialScreenPatternsCatalog, path: '[Material]/patterns')
Widget materialListAndSearchPattern(BuildContext context) => specimens.materialListAndSearchPattern(context);

@widgetbook.UseCase(name: 'Details', type: specimens.MaterialScreenPatternsCatalog, path: '[Material]/patterns')
Widget materialDetailsPattern(BuildContext context) => specimens.materialDetailsPattern(context);

@widgetbook.UseCase(name: 'Form', type: specimens.MaterialScreenPatternsCatalog, path: '[Material]/patterns')
Widget materialFormPattern(BuildContext context) => specimens.materialFormPattern(context);

class _ChoiceChipSpecimen extends StatefulWidget {
  const _ChoiceChipSpecimen();

  @override
  State<_ChoiceChipSpecimen> createState() => _ChoiceChipSpecimenState();
}

class _ChoiceChipSpecimenState extends State<_ChoiceChipSpecimen> {
  var _selectedIndex = 0;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: ds.AppSpacing.small,
    children: [
      for (var index = 0; index < 3; index++)
        ds.ChoiceChip(
          semanticId: ds.SemanticId('catalog.app-choice-chip.$index'),
          label: ['Option A', 'Option B', 'Option C'][index],
          selected: _selectedIndex == index,
          onSelected: (selected) {
            if (selected) setState(() => _selectedIndex = index);
          },
        ),
    ],
  );
}

class _CatalogLauncher extends StatelessWidget {
  const _CatalogLauncher({required this.label, required this.onPressed});

  final String label;
  final ValueChanged<BuildContext> onPressed;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.transparent,
    body: Center(
      child: FilledButton(onPressed: () => onPressed(context), child: Text(label)),
    ),
  );
}
