import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:design_system/src/automation/semantic_id.dart';
import 'package:design_system/src/widgets/app_dialog.dart';
import 'package:material_ui/material_ui.dart' show Center, FilledButton, Scaffold, Text;
// Dev-only catalog support; Widgetbook remains package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook/widgetbook.dart';
// Catalog metadata stays in dev dependencies and is excluded from production exports.
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// Two-action confirmation built from the common dialog surface.
class ConfirmDialog extends StatelessWidget {
  /// Creates actions that return false for cancellation and true for confirmation.
  const ConfirmDialog({
    required this.semanticId,
    required this.cancelSemanticId,
    required this.confirmSemanticId,
    required this.title,
    required this.message,
    required this.cancelLabel,
    required this.confirmLabel,
    this.isDestructive = false,
    super.key,
  });

  /// Stable identifier exposed to accessibility and automation tools.
  final SemanticId semanticId;

  /// Stable identifier of the cancel action.
  final SemanticId cancelSemanticId;

  /// Stable identifier of the confirm action.
  final SemanticId confirmSemanticId;

  /// Caller-provided heading; localization belongs to the caller.
  final String title;

  /// Caller-provided supporting text rendered below the heading.
  final String message;

  /// Localized text of the action that returns false.
  final String cancelLabel;

  /// Localized text of the action that returns true.
  final String confirmLabel;

  /// Whether confirmation uses destructive styling instead of default emphasis.
  final bool isDestructive;

  @override
  Widget build(BuildContext context) => AppDialog(
    semanticId: semanticId,
    title: title,
    message: message,
    actions: [
      AppDialogAction(
        semanticId: cancelSemanticId,
        label: cancelLabel,
        onPressed: () => Navigator.of(context).pop(false),
      ),
      AppDialogAction(
        semanticId: confirmSemanticId,
        label: confirmLabel,
        onPressed: () => Navigator.of(context).pop(true),
        isDefaultAction: !isDestructive,
        isDestructiveAction: isDestructive,
      ),
    ],
  );
}

/// Returns true only for confirmation; cancellation and dismissal return false.
Future<bool> showConfirmDialog({
  required BuildContext context,
  required SemanticId semanticId,
  required SemanticId cancelSemanticId,
  required SemanticId confirmSemanticId,
  required String title,
  required String message,
  required String cancelLabel,
  required String confirmLabel,
  bool isDestructive = false,
}) async =>
    await showCupertinoDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (_) => ConfirmDialog(
        semanticId: semanticId,
        cancelSemanticId: cancelSemanticId,
        confirmSemanticId: confirmSemanticId,
        title: title,
        message: message,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
        isDestructive: isDestructive,
      ),
    ) ??
    false;

/// Widgetbook entry point for exercising this component under the active theme.
@widgetbook.UseCase(name: 'Destructive confirmation', type: ConfirmDialog, path: '[Components]')
Widget confirmDialogUseCase(BuildContext context) => Scaffold(
  body: Center(
    child: FilledButton(
      onPressed: () => unawaited(
        showConfirmDialog(
          context: context,
          semanticId: const SemanticId('catalog.dialog'),
          cancelSemanticId: const SemanticId('catalog.dialog.cancel'),
          confirmSemanticId: const SemanticId('catalog.dialog.confirm'),
          title: context.knobs.string(label: 'Title', initialValue: 'Discard changes?'),
          message: context.knobs.string(label: 'Message', initialValue: 'This action cannot be undone.', maxLines: 4),
          cancelLabel: context.knobs.string(label: 'Cancel label', initialValue: 'Cancel'),
          confirmLabel: context.knobs.string(label: 'Confirm label', initialValue: 'Discard'),
          isDestructive: context.knobs.boolean(label: 'Destructive', initialValue: true),
        ),
      ),
      child: Text(context.knobs.string(label: 'Launcher label', initialValue: 'Open confirmation')),
    ),
  ),
);
