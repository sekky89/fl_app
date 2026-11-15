import 'dart:async';

import 'package:design_system/src/automation/semantic_id.dart';
import 'package:design_system/src/foundations/app_tokens.dart';
import 'package:material_ui/material_ui.dart';
// Dev-only catalog support; Widgetbook remains a package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook/widgetbook.dart';
// Catalog metadata stays in dev dependencies and is excluded from production exports.
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// Shows transient feedback with a stable identifier and live-region semantics.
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

/// Shows caller-owned sheet content inside an identified semantic container.
///
/// Completes with the modal result when the sheet closes.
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

/// Widgetbook grouping for transient live-region feedback.
abstract final class SnackbarCatalogUseCase {}

/// Widgetbook entry point for exercising this component under the active theme.
@widgetbook.UseCase(name: 'Live region message', type: SnackbarCatalogUseCase, path: '[Components]')
Widget snackbarUseCase(BuildContext context) {
  final message = context.knobs.string(label: 'Message', initialValue: 'The changes were saved.', maxLines: 4);
  return _CatalogLauncher(
    label: context.knobs.string(label: 'Launcher label', initialValue: 'Show snackbar'),
    onPressed: (context) =>
        showSnackbar(context: context, semanticId: const SemanticId('catalog.snackbar'), message: message),
  );
}

/// Widgetbook grouping for safe-area modal sheets.
abstract final class BottomSheetCatalogUseCase {}

/// Widgetbook entry point for exercising this component under the active theme.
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
      showBottomSheet<void>(
        context: context,
        semanticId: const SemanticId('catalog.sheet'),
        builder: (_) => Padding(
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
  );
}

class _CatalogLauncher extends StatelessWidget {
  const _CatalogLauncher({required this.label, required this.onPressed});

  /// Visible label supplied by the caller.
  final String label;

  /// Caller-owned handler receiving the context used to launch this preview.
  final ValueChanged<BuildContext> onPressed;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.transparent,
    body: Center(
      child: FilledButton(onPressed: () => onPressed(context), child: Text(label)),
    ),
  );
}
