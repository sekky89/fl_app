// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'step1_item_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Step1ItemPage _$Step1ItemPageFromJson(Map<String, dynamic> json) =>
    _Step1ItemPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => Step1Item.fromJson(e as Map<String, dynamic>))
          .toList(),
      hasMore: json['hasMore'] as bool,
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$Step1ItemPageToJson(_Step1ItemPage instance) =>
    <String, dynamic>{
      'items': instance.items,
      'hasMore': instance.hasMore,
      'nextCursor': instance.nextCursor,
    };
