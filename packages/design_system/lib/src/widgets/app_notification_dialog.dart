import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Center, FilledButton, Scaffold;
// Dev-only catalog support; Widgetbook remains package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../automation/semantic_id.dart';
import 'app_dialog.dart';

/// One-action notification built from the common dialog surface.
class NotificationDialog extends StatelessWidget {
  const NotificationDialog({
    required this.semanticId,
    required this.okSemanticId,
    required this.title,
    required this.message,
    required this.okLabel,
    super.key,
  });

  final SemanticId semanticId;
  final SemanticId okSemanticId;
  final String title;
  final String message;
  final String okLabel;

  @override
  Widget build(BuildContext context) => AppDialog(
    semanticId: semanticId,
    title: title,
    message: message,
    actions: [
      AppDialogAction(
        semanticId: okSemanticId,
        label: okLabel,
        onPressed: () => Navigator.of(context).pop(),
        isDefaultAction: true,
      ),
    ],
  );
}

Future<void> showNotificationDialog({
  required BuildContext context,
  required SemanticId semanticId,
  required SemanticId okSemanticId,
  required String title,
  required String message,
  required String okLabel,
}) => showCupertinoDialog<void>(
  context: context,
  barrierDismissible: false,
  builder: (_) => NotificationDialog(
    semanticId: semanticId,
    okSemanticId: okSemanticId,
    title: title,
    message: message,
    okLabel: okLabel,
  ),
);

@widgetbook.UseCase(name: 'Notification', type: NotificationDialog, path: '[Components]')
Widget notificationDialogUseCase(BuildContext context) => Scaffold(
  body: Center(
    child: FilledButton(
      onPressed: () => unawaited(
        showNotificationDialog(
          context: context,
          semanticId: const SemanticId('catalog.dialog.notification'),
          okSemanticId: const SemanticId('catalog.dialog.notification.ok'),
          title: 'Done',
          message: 'Your changes have been saved.',
          okLabel: 'OK',
        ),
      ),
      child: const Text('Open notification'),
    ),
  ),
);
