import 'package:flutter/material.dart';

import '../automation/automation_id.dart';

/// Standard icon-only action with a stable automation contract.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    required this.automationId,
    required this.tooltip,
    required this.icon,
    required this.onPressed,
    super.key,
  });

  final AutomationId automationId;
  final String tooltip;
  final Widget icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Semantics(
    key: ValueKey<String>(automationId.value),
    identifier: automationId.value,
    label: tooltip,
    button: true,
    enabled: onPressed != null,
    onTap: onPressed,
    child: ExcludeSemantics(
      child: IconButton(tooltip: tooltip, onPressed: onPressed, icon: icon),
    ),
  );
}
