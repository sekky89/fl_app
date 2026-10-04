// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_stock_posting_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateStockPostingRequest _$CreateStockPostingRequestFromJson(
  Map<String, dynamic> json,
) => _CreateStockPostingRequest(
  clientOperationId: json['clientOperationId'] as String,
  postingType: CreateStockPostingRequestPostingType.fromJson(
    json['postingType'] as String,
  ),
  lines: (json['lines'] as List<dynamic>)
      .map((e) => StockPostingLine.fromJson(e as Map<String, dynamic>))
      .toList(),
  reversesPostingId: json['reversesPostingId'] as String?,
);

Map<String, dynamic> _$CreateStockPostingRequestToJson(
  _CreateStockPostingRequest instance,
) => <String, dynamic>{
  'clientOperationId': instance.clientOperationId,
  'postingType':
      _$CreateStockPostingRequestPostingTypeEnumMap[instance.postingType]!,
  'lines': instance.lines,
  'reversesPostingId': instance.reversesPostingId,
};

const _$CreateStockPostingRequestPostingTypeEnumMap = {
  CreateStockPostingRequestPostingType.opening: 'opening',
  CreateStockPostingRequestPostingType.receipt: 'receipt',
  CreateStockPostingRequestPostingType.shipment: 'shipment',
  CreateStockPostingRequestPostingType.transfer: 'transfer',
  CreateStockPostingRequestPostingType.packageConversion: 'package_conversion',
  CreateStockPostingRequestPostingType.ownershipTransfer: 'ownership_transfer',
  CreateStockPostingRequestPostingType.adjustment: 'adjustment',
  CreateStockPostingRequestPostingType.reversal: 'reversal',
  CreateStockPostingRequestPostingType.$unknown: r'$unknown',
};
