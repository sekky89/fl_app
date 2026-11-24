// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lot_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LotRecord _$LotRecordFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['name', 'id'],
    requiredKeys: const ['name', 'id'],
    disallowNullValues: const ['id'],
  );
  return LotRecord(name: json['name'] as String?, id: LotRecord._read_id(json['id']));
}

Map<String, dynamic> _$LotRecordToJson(LotRecord instance) => <String, dynamic>{
  'name': instance.name,
  'id': ?LotRecord._write_id(instance.id),
};
