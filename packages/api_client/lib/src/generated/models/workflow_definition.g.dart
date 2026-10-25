// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workflow_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkflowDefinition _$WorkflowDefinitionFromJson(Map<String, dynamic> json) => _WorkflowDefinition(
  workflowId: json['workflowId'] as TechnicalId,
  menuOrder: (json['menuOrder'] as num).toInt(),
  menuLabel: LocalizedText.fromJson(json['menuLabel'] as Map<String, dynamic>),
  iconKey: json['iconKey'] as String,
  rootRouteId: json['rootRouteId'] as TechnicalId,
  steps: (json['steps'] as List<dynamic>)
      .map((e) => WorkflowStepDefinition.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$WorkflowDefinitionToJson(_WorkflowDefinition instance) => <String, dynamic>{
  'workflowId': instance.workflowId,
  'menuOrder': instance.menuOrder,
  'menuLabel': instance.menuLabel,
  'iconKey': instance.iconKey,
  'rootRouteId': instance.rootRouteId,
  'steps': instance.steps,
};
