import 'dart:async';

import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../foundations/app_tokens.dart';
import '../automation/semantic_id.dart';

void showSnackbar({required BuildContext context, required SemanticId semanticId, required String message}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Semantics(
        key: ValueKey<String>(semanticId.value),
        identifier: semanticId.value,
        liveRegion: true,
        child: Text(message),
      ),
    ),
  );
}

Future<T?> showBottomSheet<T>({
  required BuildContext context,
  required SemanticId semanticId,
  required WidgetBuilder builder,
  bool isScrollControlled = false,
  bool useSafeArea = true,
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: isScrollControlled,
  useSafeArea: useSafeArea,
  builder: (context) => Semantics(
    key: ValueKey<String>(semanticId.value),
    identifier: semanticId.value,
    container: true,
    explicitChildNodes: true,
    child: builder(context),
  ),
);

@widgetbook.UseCase(name: 'Live region message', type: SnackbarCatalogLauncher)
Widget snackbarUseCase(BuildContext context) => SnackbarCatalogLauncher(
  launcherLabel: context.knobs.string(label: 'Launcher label', initialValue: 'Show snackbar'),
  message: context.knobs.string(label: 'Message', initialValue: 'The changes were saved.', maxLines: 4),
);

class SnackbarCatalogLauncher extends StatelessWidget {
  const SnackbarCatalogLauncher({required this.launcherLabel, required this.message, super.key});

  final String launcherLabel;
  final String message;

  @override
  Widget build(BuildContext context) => _FeedbackLauncherSurface(
    child: Semantics(
      key: const ValueKey<String>('catalog.snackbar.launcher'),
      identifier: const SemanticId('catalog.snackbar.launcher').value,
      label: launcherLabel,
      button: true,
      onTap: () => showSnackbar(context: context, semanticId: const SemanticId('catalog.snackbar'), message: message),
      excludeSemantics: true,
      child: FilledButton(
        onPressed: () =>
            showSnackbar(context: context, semanticId: const SemanticId('catalog.snackbar'), message: message),
        child: Text(launcherLabel),
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'Safe-area sheet', type: BottomSheetCatalogLauncher)
Widget bottomSheetUseCase(BuildContext context) => BottomSheetCatalogLauncher(
  launcherLabel: context.knobs.string(label: 'Launcher label', initialValue: 'Open bottom sheet'),
  title: context.knobs.string(label: 'Title', initialValue: 'Sheet content'),
  message: context.knobs.string(
    label: 'Message',
    initialValue: 'Bottom sheets keep feature-specific behavior outside.',
    maxLines: 4,
  ),
);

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
  Widget build(BuildContext context) => _FeedbackLauncherSurface(
    child: Semantics(
      key: const ValueKey<String>('catalog.sheet.launcher'),
      identifier: const SemanticId('catalog.sheet.launcher').value,
      label: launcherLabel,
      button: true,
      onTap: () => unawaited(
        showBottomSheet<void>(
          context: context,
          semanticId: const SemanticId('catalog.sheet'),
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
      excludeSemantics: true,
      child: FilledButton(
        onPressed: () => unawaited(
          showBottomSheet<void>(
            context: context,
            semanticId: const SemanticId('catalog.sheet'),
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
        child: Text(launcherLabel),
      ),
    ),
  );
}

class _FeedbackLauncherSurface extends StatelessWidget {
  const _FeedbackLauncherSurface({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.transparent,
    body: Center(child: child),
  );
}
