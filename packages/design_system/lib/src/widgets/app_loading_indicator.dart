import 'package:flutter/material.dart';

import '../automation/automation_id.dart';

/// A consistently sized progress indicator with an automation identifier.
class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({
    required this.automationId,
    this.semanticsLabel,
    this.size = 24,
    this.strokeWidth = 2.5,
    super.key,
  });

  final AutomationId automationId;
  final String? semanticsLabel;
  final double size;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      key: ValueKey<String>(automationId.value),
      identifier: automationId.value,
      label: semanticsLabel,
      value: 'loading',
      child: SizedBox.square(
        dimension: size,
        child: CircularProgressIndicator(strokeWidth: strokeWidth),
      ),
    );
  }
}
