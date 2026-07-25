import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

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

@widgetbook.UseCase(name: 'Progress', type: AppLoadingIndicator)
Widget appLoadingIndicatorUseCase(BuildContext context) => AppLoadingIndicator(
  automationId: const AutomationId('catalog.loading-indicator'),
  semanticsLabel: context.knobs.stringOrNull(label: 'Semantics label', initialValue: 'Loading'),
  size: context.knobs.double.slider(label: 'Size', initialValue: 24, min: 12, max: 96, divisions: 14),
  strokeWidth: context.knobs.double.slider(label: 'Stroke width', initialValue: 2.5, min: 0.5, max: 8, divisions: 15),
);
