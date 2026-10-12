// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_balance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockBalance _$StockBalanceFromJson(Map<String, dynamic> json) => _StockBalance(
  stockBalanceId: (json['stockBalanceId'] as num).toInt(),
  ownerOrgId: (json['ownerOrgId'] as num).toInt(),
  itemVariantId: (json['itemVariantId'] as num).toInt(),
  locationId: (json['locationId'] as num).toInt(),
  lotId: (json['lotId'] as num).toInt(),
  stockStatusId: (json['stockStatusId'] as num).toInt(),
  quantity: (json['quantity'] as num).toInt(),
  reservedQuantity: (json['reservedQuantity'] as num).toInt(),
  availableQuantity: (json['availableQuantity'] as num).toInt(),
);

Map<String, dynamic> _$StockBalanceToJson(_StockBalance instance) => <String, dynamic>{
  'stockBalanceId': instance.stockBalanceId,
  'ownerOrgId': instance.ownerOrgId,
  'itemVariantId': instance.itemVariantId,
  'locationId': instance.locationId,
  'lotId': instance.lotId,
  'stockStatusId': instance.stockStatusId,
  'quantity': instance.quantity,
  'reservedQuantity': instance.reservedQuantity,
  'availableQuantity': instance.availableQuantity,
};
