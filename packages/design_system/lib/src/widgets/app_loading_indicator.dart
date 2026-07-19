import 'package:flutter/material.dart';

/// A consistently sized progress indicator with an automation identifier.
class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({
    required this.automationId,
    this.semanticsLabel,
    this.size = 24,
    this.strokeWidth = 2.5,
    super.key,
  });

  final String automationId;
  final String? semanticsLabel;
  final double size;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      key: ValueKey<String>(automationId),
      identifier: automationId,
      label: semanticsLabel,
      value: 'loading',
      child: SizedBox.square(
        dimension: size,
        child: CircularProgressIndicator(strokeWidth: strokeWidth),
      ),
    );
  }
}
