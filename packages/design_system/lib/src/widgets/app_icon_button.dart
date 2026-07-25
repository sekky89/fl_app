import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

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

@widgetbook.UseCase(name: 'Playground', type: AppIconButton)
Widget appIconButtonPlayground(BuildContext context) => AppIconButton(
  automationId: const AutomationId('catalog.app-icon-button'),
  tooltip: context.knobs.string(label: 'Tooltip', initialValue: 'Tooltip'),
  icon: const Icon(Icons.widgets_outlined),
  onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
);
