// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_parameter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorParameter _$ErrorParameterFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['name', 'value'],
    requiredKeys: const ['name', 'value'],
    disallowNullValues: const ['name', 'value'],
  );
  return ErrorParameter(name: json['name'] as String, value: json['value'] as String);
}

Map<String, dynamic> _$ErrorParameterToJson(ErrorParameter instance) => <String, dynamic>{
  'name': instance.name,
  'value': instance.value,
};
