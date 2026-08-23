import 'package:flutter/material.dart' hide IconButton;
import 'package:flutter/material.dart' as material show IconButton;
// Dev-only catalog support; Widgetbook remains a package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook/widgetbook.dart';
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../automation/semantic_id.dart';

/// Standard icon-only action with a stable automation contract.
class IconButton extends StatelessWidget {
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

  final SemanticId semanticId;
  final String tooltip;
  final Widget icon;
  final VoidCallback? onPressed;
  final double? iconSize;
  final EdgeInsetsGeometry? padding;
  final BoxConstraints? constraints;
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

@widgetbook.UseCase(name: 'Playground', type: IconButton, path: '[Components]')
Widget iconButtonUseCase(BuildContext context) => IconButton(
  semanticId: const SemanticId('catalog.app-icon-button'),
  tooltip: context.knobs.string(label: 'Tooltip', initialValue: 'Tooltip'),
  icon: const Icon(Icons.widgets_outlined),
  onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true) ? () {} : null,
);
