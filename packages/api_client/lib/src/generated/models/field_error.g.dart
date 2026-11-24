// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'field_error.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FieldError _$FieldErrorFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['targetItemId', 'fieldId', 'code', 'parameters'],
    requiredKeys: const ['fieldId', 'code', 'parameters'],
    disallowNullValues: const ['targetItemId', 'code', 'parameters'],
  );
  return FieldError(
    targetItemId: json['targetItemId'] as String?,
    fieldId: FieldError._read_fieldId(json['fieldId']),
    code: json['code'] as String,
    parameters: (json['parameters'] as List<dynamic>)
        .map((e) => ErrorParameter.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

Map<String, dynamic> _$FieldErrorToJson(FieldError instance) => <String, dynamic>{
  'targetItemId': ?instance.targetItemId,
  'fieldId': FieldError._write_fieldId(instance.fieldId),
  'code': instance.code,
  'parameters': instance.parameters.map((e) => e.toJson()).toList(),
};
