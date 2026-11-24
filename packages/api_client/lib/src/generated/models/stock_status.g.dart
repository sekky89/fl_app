// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockStatus _$StockStatusFromJson(Map<String, dynamic> json) {
  $checkKeys(json, allowedKeys: const ['id'], requiredKeys: const ['id'], disallowNullValues: const ['id']);
  return StockStatus(id: StockStatus._read_id(json['id']));
}

Map<String, dynamic> _$StockStatusToJson(StockStatus instance) => <String, dynamic>{
  'id': ?StockStatus._write_id(instance.id),
};
