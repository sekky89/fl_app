// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActionDefinition _$ActionDefinitionFromJson(Map<String, dynamic> json) =>
    _ActionDefinition(
      actionId: json['actionId'] as String,
      label: LocalizedText.fromJson(json['label'] as Map<String, dynamic>),
      target: ActionDefinitionTarget.fromJson(json['target'] as String),
      inputFields: (json['inputFields'] as List<dynamic>)
          .map((e) => ActionFieldDefinition.fromJson(e as Map<String, dynamic>))
          .toList(),
      requiresConfirmation: json['requiresConfirmation'] as bool? ?? false,
    );

Map<String, dynamic> _$ActionDefinitionToJson(_ActionDefinition instance) =>
    <String, dynamic>{
      'actionId': instance.actionId,
      'label': instance.label,
      'target': _$ActionDefinitionTargetEnumMap[instance.target]!,
      'inputFields': instance.inputFields,
      'requiresConfirmation': instance.requiresConfirmation,
    };

const _$ActionDefinitionTargetEnumMap = {
  ActionDefinitionTarget.singleItem: 'single_item',
  ActionDefinitionTarget.selectedItems: 'selected_items',
  ActionDefinitionTarget.entireStep: 'entire_step',
  ActionDefinitionTarget.$unknown: r'$unknown',
};
