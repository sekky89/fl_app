import 'package:design_system/src/automation/semantic_id.dart';
import 'package:material_ui/material_ui.dart' as material show IconButton;
import 'package:material_ui/material_ui.dart' hide IconButton;
// Dev-only catalog support; Widgetbook remains a package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook/widgetbook.dart';
// Catalog metadata stays in dev dependencies and is excluded from production exports.
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// Standard icon-only action with a stable automation contract.
class IconButton extends StatelessWidget {
  /// Creates an identified icon action; a null handler disables interaction.
  const IconButton({
    required this.semanticId,
    required this.tooltip,
    required this.icon,
    required this.onPressed,
    this.iconSize,
    this.padding,
    this.constraints,
    this.style,
    super.key,
  });

  /// Stable identifier exposed to accessibility and automation tools.
  final SemanticId semanticId;

  /// Visible tooltip and accessible action label.
  final String tooltip;

  /// Visual icon; state surfaces choose a default when omitted.
  final Widget icon;

  /// Caller-owned action handler; nullable handlers render disabled controls.
  final VoidCallback? onPressed;

  /// Optional icon dimension passed to the Material control.
  final double? iconSize;

  /// Optional content inset passed to the Material control.
  final EdgeInsetsGeometry? padding;

  /// Optional size constraints passed to the Material control.
  final BoxConstraints? constraints;

  /// Optional Material button styling.
  final ButtonStyle? style;

  @override
  Widget build(BuildContext context) => Semantics(
    key: ValueKey<String>(semanticId.value),
    identifier: semanticId.value,
    label: tooltip,
    button: true,
    enabled: onPressed != null,
    onTap: onPressed,
    child: ExcludeSemantics(
      child: material.IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        iconSize: iconSize,
        padding: padding,
        constraints: constraints,
        style: style,
        icon: icon,
      ),
    ),
  );
}

/// Widgetbook entry point for exercising this component under the active theme.
@widgetbook.UseCase(name: 'Playground', type: IconButton, path: '[Components]')
Widget iconButtonUseCase(BuildContext context) => IconButton(
  semanticId: const SemanticId('catalog.app-icon-button'),
  tooltip: context.knobs.string(label: 'Tooltip', initialValue: 'Tooltip'),
  icon: const Icon(Icons.widgets_outlined),
  onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
);
