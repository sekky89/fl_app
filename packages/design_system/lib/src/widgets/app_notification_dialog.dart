import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:design_system/src/automation/semantic_id.dart';
import 'package:design_system/src/widgets/app_dialog.dart';
import 'package:material_ui/material_ui.dart' show Center, FilledButton, Scaffold;
// Dev-only catalog support; Widgetbook remains package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// One-action notification built from the common dialog surface.
class NotificationDialog extends StatelessWidget {
  /// Creates a notification whose only action dismisses the dialog.
  const NotificationDialog({
    required this.semanticId,
    required this.okSemanticId,
    required this.title,
    required this.message,
    required this.okLabel,
    super.key,
  });

  /// Stable identifier exposed to accessibility and automation tools.
  final SemanticId semanticId;

  /// Stable identifier of the dismiss action.
  final SemanticId okSemanticId;

  /// Caller-provided heading; localization belongs to the caller.
  final String title;

  /// Caller-provided supporting text rendered below the heading.
  final String message;

  /// Localized label of the action that dismisses the notification.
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

/// Shows a notification and completes after its dismiss action closes it.
Future<void> showNotificationDialog({
  required BuildContext context,
  required SemanticId semanticId,
  required SemanticId okSemanticId,
  required String title,
  required String message,
  required String okLabel,
}) => showCupertinoDialog<void>(
  context: context,
  builder: (_) => NotificationDialog(
    semanticId: semanticId,
    okSemanticId: okSemanticId,
    title: title,
    message: message,
    okLabel: okLabel,
  ),
);

/// Widgetbook entry point for exercising this component under the active theme.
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
