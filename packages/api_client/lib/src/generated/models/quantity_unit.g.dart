// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quantity_unit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuantityUnit _$QuantityUnitFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'code', 'name'],
    requiredKeys: const ['id', 'code', 'name'],
    disallowNullValues: const ['id', 'code', 'name'],
  );
  return QuantityUnit(
    id: QuantityUnit._read_id(json['id']),
    code: json['code'] as String,
    name: json['name'] as String,
  );
}

Map<String, dynamic> _$QuantityUnitToJson(QuantityUnit instance) => <String, dynamic>{
  'id': ?QuantityUnit._write_id(instance.id),
  'code': instance.code,
  'name': instance.name,
};
