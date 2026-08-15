import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../automation/automation_id.dart';

/// A compact determinate progress indicator with a centered percentage label.
class AppProgressIndicator extends StatelessWidget {
  const AppProgressIndicator({
    required this.automationId,
    required this.percent,
    required this.semanticsLabel,
    super.key,
  }) : assert(percent >= 0 && percent <= 100);

  final AutomationId automationId;
  final int percent;
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      key: ValueKey<String>(automationId.value),
      identifier: automationId.value,
      label: semanticsLabel,
      value: '$percent%',
      child: ExcludeSemantics(
        child: SizedBox.square(
          dimension: 40,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(value: percent / 100),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: '$percent'),
                    const TextSpan(
                      text: '%',
                      style: TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

@widgetbook.UseCase(name: 'Progress', type: AppProgressIndicator)
Widget appProgressIndicatorUseCase(BuildContext context) {
  final percent = context.knobs.double.slider(
    label: 'Percent',
    initialValue: 42,
    min: 0,
    max: 100,
    divisions: 100,
  );
  return AppProgressIndicator(
    automationId: const AutomationId('catalog.progress-indicator'),
    percent: percent.round(),
    semanticsLabel: 'Progress',
  );
}
