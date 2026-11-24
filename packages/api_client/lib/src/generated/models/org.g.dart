// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'org.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Org _$OrgFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'code', 'name'],
    requiredKeys: const ['id', 'code', 'name'],
    disallowNullValues: const ['id', 'code', 'name'],
  );
  return Org(id: Org._read_id(json['id']), code: json['code'] as String, name: json['name'] as String);
}

Map<String, dynamic> _$OrgToJson(Org instance) => <String, dynamic>{
  'id': ?Org._write_id(instance.id),
  'code': instance.code,
  'name': instance.name,
};
