import 'package:flutter/material.dart' hide ProgressIndicator;
// Dev-only catalog support; Widgetbook remains a package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook/widgetbook.dart';
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../automation/semantic_id.dart';

/// A compact determinate progress indicator with a centered percentage label.
class ProgressIndicator extends StatelessWidget {
  const ProgressIndicator({required this.semanticId, required this.percent, required this.semanticsLabel, super.key})
    : assert(percent >= 0 && percent <= 100);

  final SemanticId semanticId;
  final int percent;
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      key: ValueKey<String>(semanticId.value),
      identifier: semanticId.value,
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
                      style: TextStyle(fontSize: 8, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 13, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

@widgetbook.UseCase(name: 'Progress', type: ProgressIndicator, path: '[Components]')
Widget progressIndicatorUseCase(BuildContext context) => ProgressIndicator(
  semanticId: const SemanticId('catalog.progress-indicator'),
  percent: context.knobs.double.slider(label: 'Percent', initialValue: 42, min: 0, max: 100, divisions: 100).round(),
  semanticsLabel: 'Progress',
);
