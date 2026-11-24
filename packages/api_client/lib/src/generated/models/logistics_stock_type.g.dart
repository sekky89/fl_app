// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_stock_type.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogisticsStockType _$LogisticsStockTypeFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'code', 'name'],
    requiredKeys: const ['id', 'code', 'name'],
    disallowNullValues: const ['id', 'code', 'name'],
  );
  return LogisticsStockType(
    id: LogisticsStockType._read_id(json['id']),
    code: json['code'] as String,
    name: json['name'] as String,
  );
}

Map<String, dynamic> _$LogisticsStockTypeToJson(LogisticsStockType instance) => <String, dynamic>{
  'id': ?LogisticsStockType._write_id(instance.id),
  'code': instance.code,
  'name': instance.name,
};
