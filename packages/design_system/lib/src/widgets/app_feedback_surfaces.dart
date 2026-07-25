import 'dart:async';

import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../foundations/app_tokens.dart';
import '../automation/automation_id.dart';
import 'app_button.dart';

void showAppSnackbar({required BuildContext context, required AutomationId automationId, required String message}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Semantics(
        key: ValueKey<String>(automationId.value),
        identifier: automationId.value,
        liveRegion: true,
        child: Text(message),
      ),
    ),
  );
}

Future<T?> showAppBottomSheet<T>({
  required BuildContext context,
  required AutomationId automationId,
  required WidgetBuilder builder,
  bool isScrollControlled = false,
  bool useSafeArea = true,
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: isScrollControlled,
  useSafeArea: useSafeArea,
  builder: (context) => Semantics(
    key: ValueKey<String>(automationId.value),
    identifier: automationId.value,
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
    child: AppButton(
      automationId: const AutomationId('catalog.snackbar.launcher'),
      label: launcherLabel,
      onPressed: () =>
          showAppSnackbar(context: context, automationId: const AutomationId('catalog.snackbar'), message: message),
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
    child: AppButton(
      automationId: const AutomationId('catalog.sheet.launcher'),
      label: launcherLabel,
      onPressed: () => unawaited(
        showAppBottomSheet<void>(
          context: context,
          automationId: const AutomationId('catalog.sheet'),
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

class _FeedbackLauncherSurface extends StatelessWidget {
  const _FeedbackLauncherSurface({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.transparent,
    body: Center(child: child),
  );
}
