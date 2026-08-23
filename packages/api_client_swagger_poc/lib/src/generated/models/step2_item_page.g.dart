// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'step2_item_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Step2ItemPage _$Step2ItemPageFromJson(Map<String, dynamic> json) =>
    _Step2ItemPage(
      step1Item: ItemReference.fromJson(
        json['step1Item'] as Map<String, dynamic>,
      ),
      items: (json['items'] as List<dynamic>)
          .map((e) => Step2Item.fromJson(e as Map<String, dynamic>))
          .toList(),
      hasMore: json['hasMore'] as bool,
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$Step2ItemPageToJson(_Step2ItemPage instance) =>
    <String, dynamic>{
      'step1Item': instance.step1Item,
      'items': instance.items,
      'hasMore': instance.hasMore,
      'nextCursor': instance.nextCursor,
    };
