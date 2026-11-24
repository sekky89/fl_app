// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_movement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockMovement _$StockMovementFromJson(Map<String, dynamic> json) {
  $checkKeys(json, allowedKeys: const ['id'], requiredKeys: const ['id'], disallowNullValues: const ['id']);
  return StockMovement(id: StockMovement._read_id(json['id']));
}

Map<String, dynamic> _$StockMovementToJson(StockMovement instance) => <String, dynamic>{
  'id': ?StockMovement._write_id(instance.id),
};
