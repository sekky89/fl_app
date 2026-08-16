import 'dart:async';

import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../automation/semantic_id.dart';

/// Provider-free confirmation primitive shared by feature effect handlers.
class ConfirmDialog extends StatelessWidget {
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

  final SemanticId semanticId;
  final SemanticId cancelSemanticId;
  final SemanticId confirmSemanticId;
  final String title;
  final String message;
  final String cancelLabel;
  final String confirmLabel;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) => Semantics(
    key: ValueKey<String>(semanticId.value),
    identifier: semanticId.value,
    container: true,
    child: AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        Semantics(
          key: ValueKey<String>(cancelSemanticId.value),
          identifier: cancelSemanticId.value,
          label: cancelLabel,
          button: true,
          onTap: () => Navigator.of(context).pop(false),
          excludeSemantics: true,
          child: TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(cancelLabel)),
        ),
        Semantics(
          key: ValueKey<String>(confirmSemanticId.value),
          identifier: confirmSemanticId.value,
          label: confirmLabel,
          button: true,
          onTap: () => Navigator.of(context).pop(true),
          excludeSemantics: true,
          child: FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: isDestructive
                ? FilledButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.error,
                    foregroundColor: Theme.of(context).colorScheme.onError,
                  )
                : null,
            child: Text(confirmLabel),
          ),
        ),
      ],
    ),
  );
}

@widgetbook.UseCase(name: 'Destructive confirmation', type: ConfirmDialog)
Widget appConfirmDialogUseCase(BuildContext context) => _ConfirmDialogLauncher(
  launcherLabel: context.knobs.string(label: 'Launcher label', initialValue: 'Open confirmation'),
  title: context.knobs.string(label: 'Title', initialValue: 'Discard changes?'),
  message: context.knobs.string(label: 'Message', initialValue: 'This action cannot be undone.', maxLines: 4),
  cancelLabel: context.knobs.string(label: 'Cancel label', initialValue: 'Cancel'),
  confirmLabel: context.knobs.string(label: 'Confirm label', initialValue: 'Discard'),
  isDestructive: context.knobs.boolean(label: 'Destructive', initialValue: true),
);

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
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.transparent,
    body: Center(
      child: Semantics(
        key: const ValueKey<String>('catalog.dialog.launcher'),
        identifier: const SemanticId('catalog.dialog.launcher').value,
        label: launcherLabel,
        button: true,
        onTap: () => unawaited(
          showConfirmDialog(
            context: context,
            semanticId: const SemanticId('catalog.dialog'),
            cancelSemanticId: const SemanticId('catalog.dialog.cancel'),
            confirmSemanticId: const SemanticId('catalog.dialog.confirm'),
            title: title,
            message: message,
            cancelLabel: cancelLabel,
            confirmLabel: confirmLabel,
            isDestructive: isDestructive,
          ),
        ),
        excludeSemantics: true,
        child: FilledButton(
          onPressed: () => unawaited(
            showConfirmDialog(
              context: context,
              semanticId: const SemanticId('catalog.dialog'),
              cancelSemanticId: const SemanticId('catalog.dialog.cancel'),
              confirmSemanticId: const SemanticId('catalog.dialog.confirm'),
              title: title,
              message: message,
              cancelLabel: cancelLabel,
              confirmLabel: confirmLabel,
              isDestructive: isDestructive,
            ),
          ),
          child: Text(launcherLabel),
        ),
      ),
    ),
  );
}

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
    await showDialog<bool>(
      context: context,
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
