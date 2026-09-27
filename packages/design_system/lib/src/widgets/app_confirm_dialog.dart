import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Center, FilledButton, Scaffold, Text;
// Dev-only catalog support; Widgetbook remains package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook/widgetbook.dart';
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../automation/semantic_id.dart';
import 'app_dialog.dart';

/// Two-action confirmation built from the common dialog surface.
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
