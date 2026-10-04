// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_balance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockBalance _$StockBalanceFromJson(Map<String, dynamic> json) =>
    _StockBalance(
      ownerPartyId: json['ownerPartyId'] as String,
      productId: json['productId'] as String,
      lotId: json['lotId'] as String?,
      locationId: json['locationId'] as String,
      quantity: json['quantity'] as String,
      asOfPostingSequence: (json['asOfPostingSequence'] as num).toInt(),
    );

Map<String, dynamic> _$StockBalanceToJson(_StockBalance instance) =>
    <String, dynamic>{
      'ownerPartyId': instance.ownerPartyId,
      'productId': instance.productId,
      'lotId': instance.lotId,
      'locationId': instance.locationId,
      'quantity': instance.quantity,
      'asOfPostingSequence': instance.asOfPostingSequence,
    };
