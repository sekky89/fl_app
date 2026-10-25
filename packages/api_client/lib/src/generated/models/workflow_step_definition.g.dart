// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workflow_step_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkflowStepDefinition _$WorkflowStepDefinitionFromJson(Map<String, dynamic> json) => _WorkflowStepDefinition(
  stepId: json['stepId'] as TechnicalId,
  screenId: json['screenId'] as TechnicalId,
  routeId: json['routeId'] as TechnicalId,
  title: LocalizedText.fromJson(json['title'] as Map<String, dynamic>),
);

Map<String, dynamic> _$WorkflowStepDefinitionToJson(_WorkflowStepDefinition instance) => <String, dynamic>{
  'stepId': instance.stepId,
  'screenId': instance.screenId,
  'routeId': instance.routeId,
  'title': instance.title,
};
