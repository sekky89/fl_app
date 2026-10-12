// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workflow_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkflowDefinition _$WorkflowDefinitionFromJson(Map<String, dynamic> json) => _WorkflowDefinition(
  workflowId: json['workflowId'] as String,
  menuOrder: (json['menuOrder'] as num).toInt(),
  menuLabel: LocalizedText.fromJson(json['menuLabel'] as Map<String, dynamic>),
  iconKey: json['iconKey'] as String,
  rootRouteId: json['rootRouteId'] as String,
  step1: ListStepDefinition.fromJson(json['step1'] as Map<String, dynamic>),
  step2: ListStepDefinition.fromJson(json['step2'] as Map<String, dynamic>),
);

Map<String, dynamic> _$WorkflowDefinitionToJson(_WorkflowDefinition instance) => <String, dynamic>{
  'workflowId': instance.workflowId,
  'menuOrder': instance.menuOrder,
  'menuLabel': instance.menuLabel,
  'iconKey': instance.iconKey,
  'rootRouteId': instance.rootRouteId,
  'step1': instance.step1,
  'step2': instance.step2,
};
