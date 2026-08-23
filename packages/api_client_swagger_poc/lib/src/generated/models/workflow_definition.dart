// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'action_definition.dart';
import 'list_step_definition.dart';
import 'localized_text.dart';
import 'technical_id.dart';

part 'workflow_definition.freezed.dart';
part 'workflow_definition.g.dart';

@Freezed()
abstract class WorkflowDefinition with _$WorkflowDefinition {
  const factory WorkflowDefinition({
    required TechnicalId workflowId,
    required int menuOrder,
    required LocalizedText menuLabel,

    /// Stable icon identifier registered in the application
    required String iconKey,
    required TechnicalId rootRouteId,
    required ListStepDefinition step1,
    required ListStepDefinition step2,
    required List<ActionDefinition> actions,
  }) = _WorkflowDefinition;

  factory WorkflowDefinition.fromJson(Map<String, Object?> json) =>
      _$WorkflowDefinitionFromJson(json);
}
