// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_identifier_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductIdentifierPage _$ProductIdentifierPageFromJson(
  Map<String, dynamic> json,
) => _ProductIdentifierPage(
  items: (json['items'] as List<dynamic>)
      .map((e) => ProductIdentifier.fromJson(e as Map<String, dynamic>))
      .toList(),
  hasMore: json['hasMore'] as bool,
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$ProductIdentifierPageToJson(
  _ProductIdentifierPage instance,
) => <String, dynamic>{
  'items': instance.items,
  'hasMore': instance.hasMore,
  'nextCursor': instance.nextCursor,
};
