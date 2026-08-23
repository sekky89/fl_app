import 'package:flutter/material.dart';
// Dev-only catalog support; Widgetbook remains a package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook/widgetbook.dart';
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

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

@widgetbook.UseCase(name: 'Progress', type: LoadingIndicator, path: '[Components]')
Widget loadingIndicatorUseCase(BuildContext context) => LoadingIndicator(
  semanticId: const SemanticId('catalog.loading-indicator'),
  semanticsLabel: context.knobs.stringOrNull(label: 'Semantics label', initialValue: 'Loading'),
  size: context.knobs.double.slider(label: 'Size', initialValue: 24, min: 12, max: 96, divisions: 14),
  strokeWidth: context.knobs.double.slider(label: 'Stroke width', initialValue: 2.5, min: 0.5, max: 8, divisions: 15),
);
