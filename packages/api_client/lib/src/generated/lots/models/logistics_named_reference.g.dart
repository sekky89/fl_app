// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_named_reference.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogisticsNamedReference _$LogisticsNamedReferenceFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'name'],
    requiredKeys: const ['id', 'name'],
    disallowNullValues: const ['id'],
  );
  return LogisticsNamedReference(id: LogisticsNamedReference._read_id(json['id']), name: json['name'] as String?);
}

Map<String, dynamic> _$LogisticsNamedReferenceToJson(LogisticsNamedReference instance) => <String, dynamic>{
  'id': ?LogisticsNamedReference._write_id(instance.id),
  'name': instance.name,
};
