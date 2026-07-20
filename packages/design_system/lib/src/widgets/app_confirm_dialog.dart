import 'package:flutter/material.dart';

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

  final String automationId;
  final String cancelAutomationId;
  final String confirmAutomationId;
  final String title;
  final String message;
  final String cancelLabel;
  final String confirmLabel;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) => Semantics(
    key: ValueKey<String>(automationId),
    identifier: automationId,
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
  required String automationId,
  required String cancelAutomationId,
  required String confirmAutomationId,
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
