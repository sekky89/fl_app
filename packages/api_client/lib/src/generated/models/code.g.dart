// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'code.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Code _$CodeFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'codeTypeId', 'code', 'name'],
    requiredKeys: const ['id', 'codeTypeId', 'code', 'name'],
    disallowNullValues: const ['id', 'codeTypeId', 'code', 'name'],
  );
  return Code(
    id: Code._read_id(json['id']),
    codeTypeId: Code._read_codeTypeId(json['codeTypeId']),
    code: json['code'] as String,
    name: json['name'] as String,
  );
}

Map<String, dynamic> _$CodeToJson(Code instance) => <String, dynamic>{
  'id': ?Code._write_id(instance.id),
  'codeTypeId': ?Code._write_codeTypeId(instance.codeTypeId),
  'code': instance.code,
  'name': instance.name,
};
