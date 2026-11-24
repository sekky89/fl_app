// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'code_type.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CodeType _$CodeTypeFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'code', 'name', 'parentCodeTypeId'],
    requiredKeys: const ['id', 'code', 'name', 'parentCodeTypeId'],
    disallowNullValues: const ['id', 'code', 'name'],
  );
  return CodeType(
    id: CodeType._read_id(json['id']),
    code: json['code'] as String,
    name: json['name'] as String,
    parentCodeTypeId: CodeType._read_parentCodeTypeId(json['parentCodeTypeId']),
  );
}

Map<String, dynamic> _$CodeTypeToJson(CodeType instance) => <String, dynamic>{
  'id': ?CodeType._write_id(instance.id),
  'code': instance.code,
  'name': instance.name,
  'parentCodeTypeId': CodeType._write_parentCodeTypeId(instance.parentCodeTypeId),
};
