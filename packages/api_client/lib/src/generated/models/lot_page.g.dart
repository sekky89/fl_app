// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lot_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LotPage _$LotPageFromJson(Map<String, dynamic> json) => _LotPage(
  items: (json['items'] as List<dynamic>)
      .map((e) => Lot.fromJson(e as Map<String, dynamic>))
      .toList(),
  hasMore: json['hasMore'] as bool,
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$LotPageToJson(_LotPage instance) => <String, dynamic>{
  'items': instance.items,
  'hasMore': instance.hasMore,
  'nextCursor': instance.nextCursor,
};
