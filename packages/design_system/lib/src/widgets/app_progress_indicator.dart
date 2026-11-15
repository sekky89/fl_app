import 'package:design_system/src/automation/semantic_id.dart';
import 'package:material_ui/material_ui.dart' hide ProgressIndicator;
// Dev-only catalog support; Widgetbook remains a package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook/widgetbook.dart';
// Catalog metadata stays in dev dependencies and is excluded from production exports.
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// A compact determinate progress indicator with a centered percentage label.
class ProgressIndicator extends StatelessWidget {
  /// Creates an identified indicator with a percentage in the range 0 to 100.
  const ProgressIndicator({required this.semanticId, required this.percent, required this.semanticsLabel, super.key})
    : assert(percent >= 0 && percent <= 100, 'Progress percent must be between 0 and 100.');

  /// Stable identifier exposed to accessibility and automation tools.
  final SemanticId semanticId;

  /// Completed percentage, constrained to the inclusive range 0 through 100.
  final int percent;

  /// Accessible description supplied by the caller.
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

/// Widgetbook entry point for exercising this component under the active theme.
@widgetbook.UseCase(name: 'Progress', type: ProgressIndicator, path: '[Components]')
Widget progressIndicatorUseCase(BuildContext context) => ProgressIndicator(
  semanticId: const SemanticId('catalog.progress-indicator'),
  percent: context.knobs.double.slider(label: 'Percent', initialValue: 42, max: 100, divisions: 100).round(),
  semanticsLabel: 'Progress',
);
