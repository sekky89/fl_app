// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_posting_line.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockPostingLine _$StockPostingLineFromJson(Map<String, dynamic> json) =>
    _StockPostingLine(
      lineNo: (json['lineNo'] as num).toInt(),
      accountKind: StockPostingLineAccountKind.fromJson(
        json['accountKind'] as String,
      ),
      ownerPartyId: json['ownerPartyId'] as String,
      productId: json['productId'] as String,
      lotId: json['lotId'] as String?,
      locationId: json['locationId'] as String?,
      quantityDelta: json['quantityDelta'] as String,
    );

Map<String, dynamic> _$StockPostingLineToJson(
  _StockPostingLine instance,
) => <String, dynamic>{
  'lineNo': instance.lineNo,
  'accountKind': _$StockPostingLineAccountKindEnumMap[instance.accountKind]!,
  'ownerPartyId': instance.ownerPartyId,
  'productId': instance.productId,
  'lotId': instance.lotId,
  'locationId': instance.locationId,
  'quantityDelta': instance.quantityDelta,
};

const _$StockPostingLineAccountKindEnumMap = {
  StockPostingLineAccountKind.location: 'location',
  StockPostingLineAccountKind.valueExternal: 'external',
  StockPostingLineAccountKind.adjustment: 'adjustment',
  StockPostingLineAccountKind.$unknown: r'$unknown',
};
