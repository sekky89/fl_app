import 'package:flutter/material.dart';

import '../automation/semantic_id.dart';

/// A consistently sized progress indicator with an automation identifier.
class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({
    required this.semanticId,
    this.semanticsLabel,
    this.size = 24,
    this.strokeWidth = 2.5,
    super.key,
  });

  final SemanticId semanticId;
  final String? semanticsLabel;
  final double size;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      key: ValueKey<String>(semanticId.value),
      identifier: semanticId.value,
      label: semanticsLabel,
      value: 'loading',
      child: SizedBox.square(
        dimension: size,
        child: CircularProgressIndicator(strokeWidth: strokeWidth),
      ),
    );
  }
}
