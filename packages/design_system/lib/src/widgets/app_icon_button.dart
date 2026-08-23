import 'package:flutter/material.dart' hide IconButton;
import 'package:flutter/material.dart' as material show IconButton;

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
