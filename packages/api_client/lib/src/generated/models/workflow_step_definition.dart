// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'localized_text.dart';
import 'technical_id.dart';

part 'workflow_step_definition.freezed.dart';
part 'workflow_step_definition.g.dart';

@Freezed()
abstract class WorkflowStepDefinition with _$WorkflowStepDefinition {
  const factory WorkflowStepDefinition({
    required TechnicalId stepId,
    required TechnicalId screenId,
    required TechnicalId routeId,
    required LocalizedText title,
  }) = _WorkflowStepDefinition;

  factory WorkflowStepDefinition.fromJson(Map<String, Object?> json) => _$WorkflowStepDefinitionFromJson(json);
}
