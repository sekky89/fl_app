// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workflow_step_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkflowStepDefinition _$WorkflowStepDefinitionFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['stepId', 'screenId', 'routeId', 'title'],
    requiredKeys: const ['stepId', 'screenId', 'routeId', 'title'],
    disallowNullValues: const ['title'],
  );
  return WorkflowStepDefinition(
    stepId: WorkflowStepDefinition._read_stepId(json['stepId']),
    screenId: WorkflowStepDefinition._read_screenId(json['screenId']),
    routeId: WorkflowStepDefinition._read_routeId(json['routeId']),
    title: LocalizedText.fromJson(json['title'] as Map<String, dynamic>),
  );
}

Map<String, dynamic> _$WorkflowStepDefinitionToJson(WorkflowStepDefinition instance) => <String, dynamic>{
  'stepId': WorkflowStepDefinition._write_stepId(instance.stepId),
  'screenId': WorkflowStepDefinition._write_screenId(instance.screenId),
  'routeId': WorkflowStepDefinition._write_routeId(instance.routeId),
  'title': instance.title.toJson(),
};
