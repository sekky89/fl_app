// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_balance_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockBalanceRecord _$StockBalanceRecordFromJson(Map<String, dynamic> json) => _StockBalanceRecord(
  id: (json['id'] as num).toInt(),
  ownerOrgId: (json['ownerOrgId'] as num).toInt(),
  itemVariantId: (json['itemVariantId'] as num).toInt(),
  locationId: (json['locationId'] as num).toInt(),
  lotId: (json['lotId'] as num).toInt(),
  stockStatusId: (json['stockStatusId'] as num).toInt(),
);

Map<String, dynamic> _$StockBalanceRecordToJson(_StockBalanceRecord instance) => <String, dynamic>{
  'id': instance.id,
  'ownerOrgId': instance.ownerOrgId,
  'itemVariantId': instance.itemVariantId,
  'locationId': instance.locationId,
  'lotId': instance.lotId,
  'stockStatusId': instance.stockStatusId,
};
