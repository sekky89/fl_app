// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'field_error.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FieldError _$FieldErrorFromJson(Map<String, dynamic> json) => _FieldError(
  fieldId: json['fieldId'] as String,
  code: json['code'] as String,
  parameters: (json['parameters'] as List<dynamic>)
      .map((e) => ErrorParameter.fromJson(e as Map<String, dynamic>))
      .toList(),
  targetItemId: json['targetItemId'] as String?,
);

Map<String, dynamic> _$FieldErrorToJson(_FieldError instance) =>
    <String, dynamic>{
      'fieldId': instance.fieldId,
      'code': instance.code,
      'parameters': instance.parameters,
      'targetItemId': instance.targetItemId,
    };
