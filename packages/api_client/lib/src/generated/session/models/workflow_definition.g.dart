// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workflow_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkflowDefinition _$WorkflowDefinitionFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['workflowId', 'menuOrder', 'menuLabel', 'iconKey', 'rootRouteId', 'steps'],
    requiredKeys: const ['workflowId', 'menuOrder', 'menuLabel', 'iconKey', 'rootRouteId', 'steps'],
    disallowNullValues: const ['menuOrder', 'menuLabel', 'iconKey', 'steps'],
  );
  return WorkflowDefinition(
    workflowId: WorkflowDefinition._read_workflowId(json['workflowId']),
    menuOrder: WorkflowDefinition._read_menuOrder(json['menuOrder']),
    menuLabel: LocalizedText.fromJson(json['menuLabel'] as Map<String, dynamic>),
    iconKey: json['iconKey'] as String,
    rootRouteId: WorkflowDefinition._read_rootRouteId(json['rootRouteId']),
    steps: (json['steps'] as List<dynamic>)
        .map((e) => WorkflowStepDefinition.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

Map<String, dynamic> _$WorkflowDefinitionToJson(WorkflowDefinition instance) => <String, dynamic>{
  'workflowId': WorkflowDefinition._write_workflowId(instance.workflowId),
  'menuOrder': ?WorkflowDefinition._write_menuOrder(instance.menuOrder),
  'menuLabel': instance.menuLabel.toJson(),
  'iconKey': instance.iconKey,
  'rootRouteId': WorkflowDefinition._write_rootRouteId(instance.rootRouteId),
  'steps': instance.steps.map((e) => e.toJson()).toList(),
};
