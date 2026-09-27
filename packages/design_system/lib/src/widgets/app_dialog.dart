import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Center, FilledButton, Scaffold;
// Dev-only catalog support; Widgetbook remains package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../automation/semantic_id.dart';

/// An independently styled and handled action in an [AppDialog].
class AppDialogAction {
  const AppDialogAction({
    required this.semanticId,
    required this.label,
    required this.onPressed,
    this.textStyle,
    this.isDefaultAction = false,
    this.isDestructiveAction = false,
  });

  final SemanticId semanticId;
  final String label;
  final VoidCallback onPressed;
  final TextStyle? textStyle;
  final bool isDefaultAction;
  final bool isDestructiveAction;
}

/// Provider-free Cupertino dialog with an arbitrary number of actions.
class AppDialog extends StatelessWidget {
  const AppDialog({
    required this.semanticId,
    required this.title,
    required this.message,
    required this.actions,
    super.key,
  });

  final SemanticId semanticId;
  final String title;
  final String message;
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
