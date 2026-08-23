import 'package:flutter/cupertino.dart';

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
    child: CupertinoAlertDialog(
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
          child: CupertinoDialogAction(onPressed: () => Navigator.of(context).pop(false), child: Text(cancelLabel)),
        ),
        Semantics(
          key: ValueKey<String>(confirmSemanticId.value),
          identifier: confirmSemanticId.value,
          label: confirmLabel,
          button: true,
          onTap: () => Navigator.of(context).pop(true),
          excludeSemantics: true,
          child: CupertinoDialogAction(
            onPressed: () => Navigator.of(context).pop(true),
            isDefaultAction: !isDestructive,
            isDestructiveAction: isDestructive,
            child: Text(confirmLabel),
          ),
        ),
      ],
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
