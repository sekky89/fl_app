// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_family_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductFamilyPage _$ProductFamilyPageFromJson(Map<String, dynamic> json) =>
    _ProductFamilyPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => ProductFamily.fromJson(e as Map<String, dynamic>))
          .toList(),
      hasMore: json['hasMore'] as bool,
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$ProductFamilyPageToJson(_ProductFamilyPage instance) =>
    <String, dynamic>{
      'items': instance.items,
      'hasMore': instance.hasMore,
      'nextCursor': instance.nextCursor,
    };
