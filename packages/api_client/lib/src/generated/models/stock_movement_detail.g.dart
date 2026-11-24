// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_movement_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockMovementDetail _$StockMovementDetailFromJson(Map<String, dynamic> json) {
  $checkKeys(json, allowedKeys: const ['id'], requiredKeys: const ['id'], disallowNullValues: const ['id']);
  return StockMovementDetail(id: StockMovementDetail._read_id(json['id']));
}

Map<String, dynamic> _$StockMovementDetailToJson(StockMovementDetail instance) => <String, dynamic>{
  'id': ?StockMovementDetail._write_id(instance.id),
};
