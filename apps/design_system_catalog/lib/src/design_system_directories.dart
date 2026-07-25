import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

abstract final class DesignSystemCatalogComponents {
  static const colors = 'Colors';
  static const typography = 'Typography';
  static const spacingAndRadius = 'Spacing and radius';
  static const appButton = 'AppButton';
  static const appIconButton = 'AppIconButton';
  static const appLoadingIndicator = 'AppLoadingIndicator';
  static const appStateCard = 'AppStateCard';
  static const appBlockingOverlay = 'AppBlockingOverlay';
  static const appConfirmDialog = 'AppConfirmDialog';
  static const appSnackbar = 'AppSnackbar';
  static const appBottomSheet = 'AppBottomSheet';

  static const all = {
    colors,
    typography,
    spacingAndRadius,
    appButton,
    appIconButton,
    appLoadingIndicator,
    appStateCard,
    appBlockingOverlay,
    appConfirmDialog,
    appSnackbar,
    appBottomSheet,
  };
}

List<WidgetbookNode> buildDesignSystemDirectories() => [
  WidgetbookFolder(
    name: 'Foundations',
    children: [
      WidgetbookComponent(
        name: DesignSystemCatalogComponents.colors,
        useCases: [
          WidgetbookUseCase(
            name: 'Semantic palette',
            builder: (_) => const _ScrollableSpecimen(child: _ColorPalette()),
          ),
        ],
      ),
      WidgetbookComponent(
        name: DesignSystemCatalogComponents.typography,
        useCases: [
          WidgetbookUseCase(
            name: 'Material type scale',
            builder: (context) => _ScrollableSpecimen(
              child: _TypographySpecimen(
                sampleText: context.knobs.string(
                  label: 'Sample text',
                  initialValue: 'The quick brown fox jumps over the lazy dog.',
                  maxLines: 3,
                ),
              ),
            ),
          ),
        ],
      ),
      WidgetbookComponent(
        name: DesignSystemCatalogComponents.spacingAndRadius,
        useCases: [
          WidgetbookUseCase(
            name: 'Token scale',
            builder: (_) => const _ScrollableSpecimen(child: _TokenScale()),
          ),
        ],
      ),
    ],
  ),
  WidgetbookFolder(
    name: 'Components',
    children: [
      WidgetbookComponent(
        name: DesignSystemCatalogComponents.appButton,
        useCases: [
          WidgetbookUseCase(
            name: 'Variants',
            builder: (context) => _ButtonVariants(
              primaryLabel: context.knobs.string(label: 'Primary label', initialValue: 'Primary'),
              secondaryLabel: context.knobs.string(label: 'Secondary label', initialValue: 'Secondary'),
              destructiveLabel: context.knobs.string(label: 'Destructive label', initialValue: 'Delete'),
            ),
          ),
          WidgetbookUseCase(
            name: 'Disabled',
            builder: (context) => AppButton(
              automationId: _CatalogIds.buttonDisabled,
              label: context.knobs.string(label: 'Label', initialValue: 'Disabled action'),
              onPressed: null,
            ),
          ),
          WidgetbookUseCase(
            name: 'Loading',
            builder: (context) => AppButton(
              automationId: _CatalogIds.buttonLoading,
              label: context.knobs.string(label: 'Label', initialValue: 'Saving'),
              onPressed: _noOp,
              isLoading: context.knobs.boolean(label: 'Loading', initialValue: true),
            ),
          ),
          WidgetbookUseCase(
            name: 'Expanded with icon',
            builder: (context) => SizedBox(
              width: 360,
              child: AppButton(
                automationId: _CatalogIds.buttonExpanded,
                label: context.knobs.string(label: 'Label', initialValue: 'Scan item'),
                onPressed: _noOp,
                leading: context.knobs.boolean(label: 'Show icon', initialValue: true)
                    ? const Icon(Icons.qr_code_scanner)
                    : null,
                expand: context.knobs.boolean(label: 'Expand', initialValue: true),
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Long label',
            builder: (context) => SizedBox(
              width: 320,
              child: AppButton(
                automationId: _CatalogIds.buttonLongLabel,
                label: context.knobs.string(label: 'Label', initialValue: '選択したすべての商品をまとめて処理する', maxLines: 4),
                onPressed: _noOp,
                expand: true,
              ),
            ),
          ),
        ],
      ),
      WidgetbookComponent(
        name: DesignSystemCatalogComponents.appIconButton,
        useCases: [
          WidgetbookUseCase(
            name: 'Enabled and disabled',
            builder: (context) => _IconButtonStates(
              enabledTooltip: context.knobs.string(label: 'Enabled tooltip', initialValue: 'Refresh'),
              disabledTooltip: context.knobs.string(label: 'Disabled tooltip', initialValue: 'Unavailable'),
              enabled: context.knobs.boolean(label: 'First button enabled', initialValue: true),
            ),
          ),
        ],
      ),
      WidgetbookComponent(
        name: DesignSystemCatalogComponents.appLoadingIndicator,
        useCases: [
          WidgetbookUseCase(
            name: 'Default',
            builder: (context) => AppLoadingIndicator(
              automationId: _CatalogIds.loading,
              semanticsLabel: context.knobs.string(label: 'Semantics label', initialValue: 'Loading catalog preview'),
            ),
          ),
        ],
      ),
      WidgetbookComponent(
        name: DesignSystemCatalogComponents.appStateCard,
        useCases: [
          WidgetbookUseCase(
            name: 'Empty',
            builder: (context) => SizedBox(
              width: 420,
              child: AppStateCard(
                automationId: _CatalogIds.emptyState,
                variant: AppStateCardVariant.empty,
                title: context.knobs.string(label: 'Title', initialValue: 'No items yet'),
                message: context.knobs.string(
                  label: 'Message',
                  initialValue: 'Items added to this collection appear here.',
                  maxLines: 4,
                ),
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Error with retry',
            builder: (context) => SizedBox(
              width: 420,
              child: AppStateCard(
                automationId: _CatalogIds.errorState,
                variant: AppStateCardVariant.error,
                title: context.knobs.string(label: 'Title', initialValue: 'Could not load items'),
                message: context.knobs.string(
                  label: 'Message',
                  initialValue: 'Check the connection and try again.',
                  maxLines: 4,
                ),
                actionLabel: context.knobs.string(label: 'Action label', initialValue: 'Retry'),
                actionAutomationId: _CatalogIds.stateRetry,
                onAction: _noOp,
              ),
            ),
          ),
        ],
      ),
      WidgetbookComponent(
        name: DesignSystemCatalogComponents.appBlockingOverlay,
        useCases: [
          WidgetbookUseCase(
            name: 'Required action',
            builder: (context) => SizedBox(
              width: 420,
              height: 640,
              child: AppBlockingOverlay(
                automationId: _CatalogIds.overlay,
                title: context.knobs.string(label: 'Title', initialValue: 'Update required'),
                message: context.knobs.string(
                  label: 'Message',
                  initialValue:
                      'Install the latest version before continuing. Unsaved '
                      'work remains on this device.',
                  maxLines: 5,
                ),
                primaryActionLabel: context.knobs.string(label: 'Primary action label', initialValue: 'Update'),
                onPrimaryAction: _noOp,
                primaryActionAutomationId: _CatalogIds.overlayPrimary,
                secondaryActionLabel: context.knobs.string(label: 'Secondary action label', initialValue: 'Sign out'),
                onSecondaryAction: _noOp,
                secondaryActionAutomationId: _CatalogIds.overlaySecondary,
              ),
            ),
          ),
        ],
      ),
      WidgetbookComponent(
        name: DesignSystemCatalogComponents.appConfirmDialog,
        useCases: [
          WidgetbookUseCase(
            name: 'Destructive confirmation',
            builder: (context) => _ConfirmDialogLauncher(
              launcherLabel: context.knobs.string(label: 'Launcher label', initialValue: 'Open confirmation'),
              title: context.knobs.string(label: 'Title', initialValue: 'Discard changes?'),
              message: context.knobs.string(
                label: 'Message',
                initialValue: 'This action cannot be undone.',
                maxLines: 4,
              ),
              cancelLabel: context.knobs.string(label: 'Cancel label', initialValue: 'Cancel'),
              confirmLabel: context.knobs.string(label: 'Confirm label', initialValue: 'Discard'),
              isDestructive: context.knobs.boolean(label: 'Destructive', initialValue: true),
            ),
          ),
        ],
      ),
      WidgetbookComponent(
        name: DesignSystemCatalogComponents.appSnackbar,
        useCases: [
          WidgetbookUseCase(
            name: 'Live region message',
            builder: (context) => _SnackbarLauncher(
              launcherLabel: context.knobs.string(label: 'Launcher label', initialValue: 'Show snackbar'),
              message: context.knobs.string(label: 'Message', initialValue: 'The changes were saved.', maxLines: 4),
            ),
          ),
        ],
      ),
      WidgetbookComponent(
        name: DesignSystemCatalogComponents.appBottomSheet,
        useCases: [
          WidgetbookUseCase(
            name: 'Safe-area sheet',
            builder: (context) => _BottomSheetLauncher(
              launcherLabel: context.knobs.string(label: 'Launcher label', initialValue: 'Open bottom sheet'),
              title: context.knobs.string(label: 'Title', initialValue: 'Sheet content'),
              message: context.knobs.string(
                label: 'Message',
                initialValue: 'Bottom sheets keep feature-specific behavior outside.',
                maxLines: 4,
              ),
            ),
          ),
        ],
      ),
    ],
  ),
];

void _noOp() {}

abstract final class _CatalogIds {
  static const buttonPrimary = AutomationId('catalog.button.primary');
  static const buttonSecondary = AutomationId('catalog.button.secondary');
  static const buttonDestructive = AutomationId('catalog.button.destructive');
  static const buttonDisabled = AutomationId('catalog.button.disabled');
  static const buttonLoading = AutomationId('catalog.button.loading');
  static const buttonExpanded = AutomationId('catalog.button.expanded');
  static const buttonLongLabel = AutomationId('catalog.button.long-label');
  static const iconEnabled = AutomationId('catalog.icon.enabled');
  static const iconDisabled = AutomationId('catalog.icon.disabled');
  static const loading = AutomationId('catalog.loading');
  static const emptyState = AutomationId('catalog.state.empty');
  static const errorState = AutomationId('catalog.state.error');
  static const stateRetry = AutomationId('catalog.state.retry');
  static const overlay = AutomationId('catalog.overlay');
  static const overlayPrimary = AutomationId('catalog.overlay.primary');
  static const overlaySecondary = AutomationId('catalog.overlay.secondary');
  static const dialogLauncher = AutomationId('catalog.dialog.launcher');
  static const dialog = AutomationId('catalog.dialog');
  static const dialogCancel = AutomationId('catalog.dialog.cancel');
  static const dialogConfirm = AutomationId('catalog.dialog.confirm');
  static const snackbarLauncher = AutomationId('catalog.snackbar.launcher');
  static const snackbar = AutomationId('catalog.snackbar');
  static const sheetLauncher = AutomationId('catalog.sheet.launcher');
  static const sheet = AutomationId('catalog.sheet');
}

class _ButtonVariants extends StatelessWidget {
  const _ButtonVariants({required this.primaryLabel, required this.secondaryLabel, required this.destructiveLabel});

  final String primaryLabel;
  final String secondaryLabel;
  final String destructiveLabel;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: AppSpacing.medium,
    runSpacing: AppSpacing.medium,
    children: [
      AppButton(automationId: _CatalogIds.buttonPrimary, label: primaryLabel, onPressed: _noOp),
      AppButton(
        automationId: _CatalogIds.buttonSecondary,
        label: secondaryLabel,
        onPressed: _noOp,
        variant: AppButtonVariant.secondary,
      ),
      AppButton(
        automationId: _CatalogIds.buttonDestructive,
        label: destructiveLabel,
        onPressed: _noOp,
        variant: AppButtonVariant.destructive,
      ),
    ],
  );
}

class _IconButtonStates extends StatelessWidget {
  const _IconButtonStates({required this.enabledTooltip, required this.disabledTooltip, required this.enabled});

  final String enabledTooltip;
  final String disabledTooltip;
  final bool enabled;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      AppIconButton(
        automationId: _CatalogIds.iconEnabled,
        tooltip: enabledTooltip,
        icon: const Icon(Icons.refresh),
        onPressed: enabled ? _noOp : null,
      ),
      AppIconButton(
        automationId: _CatalogIds.iconDisabled,
        tooltip: disabledTooltip,
        icon: const Icon(Icons.cloud_off),
        onPressed: null,
      ),
    ],
  );
}

class _ConfirmDialogLauncher extends StatelessWidget {
  const _ConfirmDialogLauncher({
    required this.launcherLabel,
    required this.title,
    required this.message,
    required this.cancelLabel,
    required this.confirmLabel,
    required this.isDestructive,
  });

  final String launcherLabel;
  final String title;
  final String message;
  final String cancelLabel;
  final String confirmLabel;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) => _LauncherSurface(
    child: AppButton(
      automationId: _CatalogIds.dialogLauncher,
      label: launcherLabel,
      onPressed: () => unawaited(
        showAppConfirmDialog(
          context: context,
          automationId: _CatalogIds.dialog,
          cancelAutomationId: _CatalogIds.dialogCancel,
          confirmAutomationId: _CatalogIds.dialogConfirm,
          title: title,
          message: message,
          cancelLabel: cancelLabel,
          confirmLabel: confirmLabel,
          isDestructive: isDestructive,
        ),
      ),
    ),
  );
}

class _SnackbarLauncher extends StatelessWidget {
  const _SnackbarLauncher({required this.launcherLabel, required this.message});

  final String launcherLabel;
  final String message;

  @override
  Widget build(BuildContext context) => _LauncherSurface(
    child: AppButton(
      automationId: _CatalogIds.snackbarLauncher,
      label: launcherLabel,
      onPressed: () => showAppSnackbar(context: context, automationId: _CatalogIds.snackbar, message: message),
    ),
  );
}

class _BottomSheetLauncher extends StatelessWidget {
  const _BottomSheetLauncher({required this.launcherLabel, required this.title, required this.message});

  final String launcherLabel;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => _LauncherSurface(
    child: AppButton(
      automationId: _CatalogIds.sheetLauncher,
      label: launcherLabel,
      onPressed: () => unawaited(
        showAppBottomSheet<void>(
          context: context,
          automationId: _CatalogIds.sheet,
          builder: (context) => Padding(
            padding: const EdgeInsets.all(AppSpacing.large),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: AppSpacing.small),
                Text(message),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class _LauncherSurface extends StatelessWidget {
  const _LauncherSurface({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.transparent,
    body: Center(child: child),
  );
}

class _ScrollableSpecimen extends StatelessWidget {
  const _ScrollableSpecimen({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(child: child);
}

class _ColorPalette extends StatelessWidget {
  const _ColorPalette();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final appColors = Theme.of(context).appColors;
    final colors = <(String, Color, Color)>[
      ('Primary', scheme.primary, scheme.onPrimary),
      ('Secondary', scheme.secondary, scheme.onSecondary),
      ('Surface', scheme.surface, scheme.onSurface),
      ('Error', scheme.error, scheme.onError),
      ('Success', appColors.success, appColors.onSuccess),
      ('Warning', appColors.warning, appColors.onWarning),
    ];
    return SizedBox(
      width: 560,
      child: Wrap(
        spacing: AppSpacing.medium,
        runSpacing: AppSpacing.medium,
        children: [
          for (final (name, background, foreground) in colors)
            _ColorSwatch(name: name, background: background, foreground: foreground),
        ],
      ),
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch({required this.name, required this.background, required this.foreground});

  final String name;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) => Container(
    width: 168,
    height: 96,
    padding: const EdgeInsets.all(AppSpacing.medium),
    decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(AppRadii.medium)),
    alignment: Alignment.bottomLeft,
    child: Text(name, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: foreground)),
  );
}

class _TypographySpecimen extends StatelessWidget {
  const _TypographySpecimen({required this.sampleText});

  final String sampleText;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final styles = <(String, TextStyle?)>[
      ('Display small', textTheme.displaySmall),
      ('Headline medium', textTheme.headlineMedium),
      ('Title large', textTheme.titleLarge),
      ('Body large', textTheme.bodyLarge),
      ('Body medium', textTheme.bodyMedium),
      ('Label large', textTheme.labelLarge),
    ];
    return SizedBox(
      width: 640,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (name, style) in styles) ...[
            Text(name, style: Theme.of(context).textTheme.labelSmall),
            Text(sampleText, style: style),
            const SizedBox(height: AppSpacing.medium),
          ],
        ],
      ),
    );
  }
}

class _TokenScale extends StatelessWidget {
  const _TokenScale();

  @override
  Widget build(BuildContext context) {
    const spacing = <(String, double)>[
      ('xSmall', AppSpacing.xSmall),
      ('small', AppSpacing.small),
      ('medium', AppSpacing.medium),
      ('large', AppSpacing.large),
      ('xLarge', AppSpacing.xLarge),
    ];
    const radii = <(String, double)>[('small', AppRadii.small), ('medium', AppRadii.medium), ('large', AppRadii.large)];
    final primary = Theme.of(context).colorScheme.primary;
    return SizedBox(
      width: 520,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Spacing', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.medium),
          for (final (name, value) in spacing)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.small),
              child: Row(
                children: [
                  SizedBox(width: 80, child: Text(name)),
                  Container(width: value, height: 16, color: primary),
                  const SizedBox(width: AppSpacing.small),
                  Text('${value.toInt()} px'),
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.large),
          Text('Radius', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.medium),
          Wrap(
            spacing: AppSpacing.medium,
            children: [
              for (final (name, value) in radii)
                Column(
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(value)),
                    ),
                    const SizedBox(height: AppSpacing.small),
                    Text('$name ${value.toInt()}'),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}
