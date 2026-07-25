import 'dart:async';

import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../automation/automation_id.dart';
import 'app_button.dart';

/// Provider-free confirmation primitive shared by feature effect handlers.
class AppConfirmDialog extends StatelessWidget {
  const AppConfirmDialog({
    required this.automationId,
    required this.cancelAutomationId,
    required this.confirmAutomationId,
    required this.title,
    required this.message,
    required this.cancelLabel,
    required this.confirmLabel,
    this.isDestructive = false,
    super.key,
  });

  final AutomationId automationId;
  final AutomationId cancelAutomationId;
  final AutomationId confirmAutomationId;
  final String title;
  final String message;
  final String cancelLabel;
  final String confirmLabel;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) => Semantics(
    key: ValueKey<String>(automationId.value),
    identifier: automationId.value,
    container: true,
    child: AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        AppButton(
          automationId: cancelAutomationId,
          label: cancelLabel,
          variant: AppButtonVariant.secondary,
          onPressed: () => Navigator.of(context).pop(false),
        ),
        AppButton(
          automationId: confirmAutomationId,
          label: confirmLabel,
          variant: isDestructive ? AppButtonVariant.destructive : AppButtonVariant.primary,
          onPressed: () => Navigator.of(context).pop(true),
        ),
      ],
    ),
  );
}

@widgetbook.UseCase(name: 'Destructive confirmation', type: AppConfirmDialog)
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
      child: AppButton(
        automationId: const AutomationId('catalog.dialog.launcher'),
        label: launcherLabel,
        onPressed: () => unawaited(
          showAppConfirmDialog(
            context: context,
            automationId: const AutomationId('catalog.dialog'),
            cancelAutomationId: const AutomationId('catalog.dialog.cancel'),
            confirmAutomationId: const AutomationId('catalog.dialog.confirm'),
            title: title,
            message: message,
            cancelLabel: cancelLabel,
            confirmLabel: confirmLabel,
            isDestructive: isDestructive,
          ),
        ),
      ),
    ),
  );
}

Future<bool> showAppConfirmDialog({
  required BuildContext context,
  required AutomationId automationId,
  required AutomationId cancelAutomationId,
  required AutomationId confirmAutomationId,
  required String title,
  required String message,
  required String cancelLabel,
  required String confirmLabel,
  bool isDestructive = false,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (_) => AppConfirmDialog(
        automationId: automationId,
        cancelAutomationId: cancelAutomationId,
        confirmAutomationId: confirmAutomationId,
        title: title,
        message: message,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
        isDestructive: isDestructive,
      ),
    ) ??
    false;
