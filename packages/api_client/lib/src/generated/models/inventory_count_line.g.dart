// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_count_line.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InventoryCountLine _$InventoryCountLineFromJson(Map<String, dynamic> json) =>
    _InventoryCountLine(
      countLineId: json['countLineId'] as String,
      ownerPartyId: json['ownerPartyId'] as String,
      productId: json['productId'] as String,
      lotId: json['lotId'] as String?,
      locationId: json['locationId'] as String,
      countedQuantity: json['countedQuantity'] as String,
      baselinePostingSequence: (json['baselinePostingSequence'] as num).toInt(),
      baselineQuantity: json['baselineQuantity'] as String,
      version: (json['version'] as num).toInt(),
    );

Map<String, dynamic> _$InventoryCountLineToJson(_InventoryCountLine instance) =>
    <String, dynamic>{
      'countLineId': instance.countLineId,
      'ownerPartyId': instance.ownerPartyId,
      'productId': instance.productId,
      'lotId': instance.lotId,
      'locationId': instance.locationId,
      'countedQuantity': instance.countedQuantity,
      'baselinePostingSequence': instance.baselinePostingSequence,
      'baselineQuantity': instance.baselineQuantity,
      'version': instance.version,
    };
