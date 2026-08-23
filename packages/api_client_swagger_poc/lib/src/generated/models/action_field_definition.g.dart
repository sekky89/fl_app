// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_field_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActionFieldDefinition _$ActionFieldDefinitionFromJson(
  Map<String, dynamic> json,
) => _ActionFieldDefinition(
  fieldId: json['fieldId'] as String,
  label: LocalizedText.fromJson(json['label'] as Map<String, dynamic>),
  valueType: ActionFieldDefinitionValueType.fromJson(
    json['valueType'] as String,
  ),
  requiredValue: json['required'] as bool,
  maxLength: (json['maxLength'] as num?)?.toInt(),
  minimum: json['minimum'] as num?,
  maximum: json['maximum'] as num?,
);

Map<String, dynamic> _$ActionFieldDefinitionToJson(
  _ActionFieldDefinition instance,
) => <String, dynamic>{
  'fieldId': instance.fieldId,
  'label': instance.label,
  'valueType': _$ActionFieldDefinitionValueTypeEnumMap[instance.valueType]!,
  'required': instance.requiredValue,
  'maxLength': instance.maxLength,
  'minimum': instance.minimum,
  'maximum': instance.maximum,
};

const _$ActionFieldDefinitionValueTypeEnumMap = {
  ActionFieldDefinitionValueType.string: 'string',
  ActionFieldDefinitionValueType.integer: 'integer',
  ActionFieldDefinitionValueType.decimal: 'decimal',
  ActionFieldDefinitionValueType.boolean: 'boolean',
  ActionFieldDefinitionValueType.date: 'date',
  ActionFieldDefinitionValueType.dateTime: 'date_time',
  ActionFieldDefinitionValueType.$unknown: r'$unknown',
};
