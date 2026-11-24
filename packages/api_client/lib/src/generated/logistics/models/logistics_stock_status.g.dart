// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_stock_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogisticsStockStatus _$LogisticsStockStatusFromJson(Map<String, dynamic> json) {
  $checkKeys(json, allowedKeys: const ['id'], requiredKeys: const ['id'], disallowNullValues: const ['id']);
  return LogisticsStockStatus(id: LogisticsStockStatus._read_id(json['id']));
}

Map<String, dynamic> _$LogisticsStockStatusToJson(LogisticsStockStatus instance) => <String, dynamic>{
  'id': ?LogisticsStockStatus._write_id(instance.id),
};
