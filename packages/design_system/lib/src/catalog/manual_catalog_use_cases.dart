import 'dart:async';

import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../automation/automation_id.dart';
import '../foundations/app_tokens.dart';
import '../widgets/app_blocking_overlay.dart';
import '../widgets/app_button.dart';
import '../widgets/app_confirm_dialog.dart';
import '../widgets/app_feedback_surfaces.dart';
import '../widgets/app_loading_indicator.dart';
import '../widgets/app_state_card.dart';

@widgetbook.UseCase(name: 'Semantic palette', type: ColorPaletteCatalogSpecimen, path: '[Foundations]')
Widget colorPaletteCatalogUseCase(BuildContext context) =>
    const _ScrollableSpecimen(child: ColorPaletteCatalogSpecimen());

@widgetbook.UseCase(name: 'Material type scale', type: TypographyCatalogSpecimen, path: '[Foundations]')
Widget typographyCatalogUseCase(BuildContext context) => _ScrollableSpecimen(
  child: TypographyCatalogSpecimen(
    sampleText: context.knobs.string(
      label: 'Sample text',
      initialValue: 'The quick brown fox jumps over the lazy dog.',
      maxLines: 3,
    ),
  ),
);

@widgetbook.UseCase(name: 'Token scale', type: TokenScaleCatalogSpecimen, path: '[Foundations]')
Widget tokenScaleCatalogUseCase(BuildContext context) => const _ScrollableSpecimen(child: TokenScaleCatalogSpecimen());

@widgetbook.UseCase(name: 'Actions', type: AppBlockingOverlay, path: '[Components]/Feedback')
Widget blockingOverlayCatalogUseCase(BuildContext context) {
  final hasSecondaryAction = context.knobs.boolean(label: 'Secondary action', initialValue: true);
  return AppBlockingOverlay(
    automationId: const AutomationId('catalog.blocking-overlay'),
    title: context.knobs.string(label: 'Title', initialValue: 'Update required'),
    message: context.knobs.string(
      label: 'Message',
      initialValue: 'Install the latest version to continue.',
      maxLines: 4,
    ),
    primaryActionLabel: context.knobs.string(label: 'Primary action label', initialValue: 'Update'),
    onPrimaryAction: () {},
    primaryActionAutomationId: const AutomationId('catalog.blocking-overlay.primary'),
    secondaryActionLabel: hasSecondaryAction
        ? context.knobs.string(label: 'Secondary action label', initialValue: 'Later')
        : null,
    onSecondaryAction: hasSecondaryAction ? () {} : null,
    secondaryActionAutomationId: hasSecondaryAction ? const AutomationId('catalog.blocking-overlay.secondary') : null,
  );
}

@widgetbook.UseCase(name: 'Empty or error', type: AppStateCard, path: '[Components]/Feedback')
Widget stateCardCatalogUseCase(BuildContext context) {
  final hasAction = context.knobs.boolean(label: 'Action', initialValue: true);
  return AppStateCard(
    automationId: const AutomationId('catalog.state-card'),
    variant: context.knobs.object.dropdown<AppStateCardVariant>(
      label: 'Variant',
      options: AppStateCardVariant.values,
      initialOption: AppStateCardVariant.empty,
    ),
    title: context.knobs.string(label: 'Title', initialValue: 'No items yet'),
    message: context.knobs.stringOrNull(label: 'Message', initialValue: 'Items will appear here after they are added.'),
    actionLabel: hasAction ? context.knobs.string(label: 'Action label', initialValue: 'Retry') : null,
    actionAutomationId: hasAction ? const AutomationId('catalog.state-card.action') : null,
    onAction: hasAction ? () {} : null,
  );
}

@widgetbook.UseCase(name: 'Progress', type: AppLoadingIndicator, path: '[Components]/Feedback')
Widget loadingIndicatorCatalogUseCase(BuildContext context) => AppLoadingIndicator(
  automationId: const AutomationId('catalog.loading-indicator'),
  semanticsLabel: context.knobs.stringOrNull(label: 'Semantics label', initialValue: 'Loading'),
  size: context.knobs.double.slider(label: 'Size', initialValue: 24, min: 12, max: 96, divisions: 14),
  strokeWidth: context.knobs.double.slider(label: 'Stroke width', initialValue: 2.5, min: 0.5, max: 8, divisions: 15),
);

@widgetbook.UseCase(name: 'Destructive confirmation', type: AppConfirmDialog, path: '[Components]/Feedback')
Widget confirmDialogCatalogUseCase(BuildContext context) => _ConfirmDialogLauncher(
  launcherLabel: context.knobs.string(label: 'Launcher label', initialValue: 'Open confirmation'),
  title: context.knobs.string(label: 'Title', initialValue: 'Discard changes?'),
  message: context.knobs.string(label: 'Message', initialValue: 'This action cannot be undone.', maxLines: 4),
  cancelLabel: context.knobs.string(label: 'Cancel label', initialValue: 'Cancel'),
  confirmLabel: context.knobs.string(label: 'Confirm label', initialValue: 'Discard'),
  isDestructive: context.knobs.boolean(label: 'Destructive', initialValue: true),
);

@widgetbook.UseCase(name: 'Live region message', type: SnackbarCatalogLauncher, path: '[Components]/Feedback')
Widget snackbarCatalogUseCase(BuildContext context) => SnackbarCatalogLauncher(
  launcherLabel: context.knobs.string(label: 'Launcher label', initialValue: 'Show snackbar'),
  message: context.knobs.string(label: 'Message', initialValue: 'The changes were saved.', maxLines: 4),
);

@widgetbook.UseCase(name: 'Safe-area sheet', type: BottomSheetCatalogLauncher, path: '[Components]/Feedback')
Widget bottomSheetCatalogUseCase(BuildContext context) => BottomSheetCatalogLauncher(
  launcherLabel: context.knobs.string(label: 'Launcher label', initialValue: 'Open bottom sheet'),
  title: context.knobs.string(label: 'Title', initialValue: 'Sheet content'),
  message: context.knobs.string(
    label: 'Message',
    initialValue: 'Bottom sheets keep feature-specific behavior outside.',
    maxLines: 4,
  ),
);

abstract final class _CatalogIds {
  static const dialogLauncher = AutomationId('catalog.dialog.launcher');
  static const dialog = AutomationId('catalog.dialog');
  static const dialogCancel = AutomationId('catalog.dialog.cancel');
  static const dialogConfirm = AutomationId('catalog.dialog.confirm');
  static const snackbarLauncher = AutomationId('catalog.snackbar.launcher');
  static const snackbar = AutomationId('catalog.snackbar');
  static const sheetLauncher = AutomationId('catalog.sheet.launcher');
  static const sheet = AutomationId('catalog.sheet');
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

class SnackbarCatalogLauncher extends StatelessWidget {
  const SnackbarCatalogLauncher({required this.launcherLabel, required this.message, super.key});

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

class BottomSheetCatalogLauncher extends StatelessWidget {
  const BottomSheetCatalogLauncher({
    required this.launcherLabel,
    required this.title,
    required this.message,
    super.key,
  });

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

class ColorPaletteCatalogSpecimen extends StatelessWidget {
  const ColorPaletteCatalogSpecimen({super.key});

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

class TypographyCatalogSpecimen extends StatelessWidget {
  const TypographyCatalogSpecimen({required this.sampleText, super.key});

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

class TokenScaleCatalogSpecimen extends StatelessWidget {
  const TokenScaleCatalogSpecimen({super.key});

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
