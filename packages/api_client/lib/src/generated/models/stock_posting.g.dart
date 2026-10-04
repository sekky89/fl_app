// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_posting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockPosting _$StockPostingFromJson(Map<String, dynamic> json) =>
    _StockPosting(
      postingId: json['postingId'] as String,
      postingSequence: (json['postingSequence'] as num).toInt(),
      clientOperationId: json['clientOperationId'] as String,
      postingType: StockPostingPostingType.fromJson(
        json['postingType'] as String,
      ),
      postedAt: DateTime.parse(json['postedAt'] as String),
      packageConversion: json['packageConversion'] == null
          ? null
          : PackageConversionSnapshot.fromJson(
              json['packageConversion'] as Map<String, dynamic>,
            ),
      lines: (json['lines'] as List<dynamic>)
          .map((e) => StockPostingLine.fromJson(e as Map<String, dynamic>))
          .toList(),
      sourceWorkResultId: json['sourceWorkResultId'] as String?,
      sourceCountId: json['sourceCountId'] as String?,
      reversesPostingId: json['reversesPostingId'] as String?,
    );

Map<String, dynamic> _$StockPostingToJson(_StockPosting instance) =>
    <String, dynamic>{
      'postingId': instance.postingId,
      'postingSequence': instance.postingSequence,
      'clientOperationId': instance.clientOperationId,
      'postingType': _$StockPostingPostingTypeEnumMap[instance.postingType]!,
      'postedAt': instance.postedAt.toIso8601String(),
      'packageConversion': instance.packageConversion,
      'lines': instance.lines,
      'sourceWorkResultId': instance.sourceWorkResultId,
      'sourceCountId': instance.sourceCountId,
      'reversesPostingId': instance.reversesPostingId,
    };

const _$StockPostingPostingTypeEnumMap = {
  StockPostingPostingType.opening: 'opening',
  StockPostingPostingType.receipt: 'receipt',
  StockPostingPostingType.shipment: 'shipment',
  StockPostingPostingType.transfer: 'transfer',
  StockPostingPostingType.packageConversion: 'package_conversion',
  StockPostingPostingType.ownershipTransfer: 'ownership_transfer',
  StockPostingPostingType.adjustment: 'adjustment',
  StockPostingPostingType.reversal: 'reversal',
  StockPostingPostingType.$unknown: r'$unknown',
};
