import 'package:flutter/material.dart';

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
