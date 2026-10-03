import 'dart:async';

import 'package:design_system/src/automation/semantic_id.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Center, FilledButton, Scaffold;
// Dev-only catalog support; Widgetbook remains package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// An independently styled and handled action in an [AppDialog].
class AppDialogAction {
  /// Creates a caller-owned action with its stable identifier and handler.
  const AppDialogAction({
    required this.semanticId,
    required this.label,
    required this.onPressed,
    this.textStyle,
    this.isDefaultAction = false,
    this.isDestructiveAction = false,
  });

  /// Stable identifier exposed to accessibility and automation tools.
  final SemanticId semanticId;

  /// Visible label supplied by the caller.
  final String label;

  /// Caller-owned handler invoked when this action is selected.
  final VoidCallback onPressed;

  /// Optional action text styling overriding the dialog default.
  final TextStyle? textStyle;

  /// Whether Cupertino emphasizes this as the preferred action.
  final bool isDefaultAction;

  /// Whether Cupertino uses destructive-action styling.
  final bool isDestructiveAction;
}

/// Provider-free Cupertino dialog with an arbitrary number of actions.
class AppDialog extends StatelessWidget {
  /// Creates an identified Cupertino dialog with ordered caller-owned actions.
  const AppDialog({
    required this.semanticId,
    required this.title,
    required this.message,
    required this.actions,
    super.key,
  });

  /// Stable identifier exposed to accessibility and automation tools.
  final SemanticId semanticId;

  /// Caller-provided heading; localization belongs to the caller.
  final String title;

  /// Caller-provided supporting text rendered below the heading.
  final String message;

  /// Actions rendered in order; each owns its label, styling, and handler.
  final List<AppDialogAction> actions;

  @override
  Widget build(BuildContext context) => Semantics(
    key: ValueKey<String>(semanticId.value),
    identifier: semanticId.value,
    container: true,
    child: CupertinoAlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        for (final action in actions)
          Semantics(
            key: ValueKey<String>(action.semanticId.value),
            identifier: action.semanticId.value,
            label: action.label,
            button: true,
            onTap: action.onPressed,
            excludeSemantics: true,
            child: CupertinoDialogAction(
              onPressed: action.onPressed,
              isDefaultAction: action.isDefaultAction,
              isDestructiveAction: action.isDestructiveAction,
              textStyle: action.textStyle,
              child: Text(action.label),
            ),
          ),
      ],
    ),
  );
}

/// Widgetbook entry point for exercising this component under the active theme.
@widgetbook.UseCase(name: 'Multiple actions', type: AppDialog, path: '[Components]')
Widget appDialogUseCase(BuildContext context) => Scaffold(
  body: Center(
    child: FilledButton(
      onPressed: () => unawaited(
        showCupertinoDialog<void>(
          context: context,
          builder: (dialogContext) => AppDialog(
            semanticId: const SemanticId('catalog.dialog.multiple'),
            title: 'Choose an option',
            message: 'Each action can have its own style and handler.',
            actions: [
              for (var index = 0; index < 3; index++)
                AppDialogAction(
                  semanticId: SemanticId('catalog.dialog.multiple.$index'),
                  label: 'Option ${index + 1}',
                  onPressed: () => Navigator.of(dialogContext).pop(),
                ),
            ],
          ),
        ),
      ),
      child: const Text('Open multiple actions'),
    ),
  ),
);
