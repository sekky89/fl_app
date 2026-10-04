// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'party_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PartyPage _$PartyPageFromJson(Map<String, dynamic> json) => _PartyPage(
  items: (json['items'] as List<dynamic>)
      .map((e) => Party.fromJson(e as Map<String, dynamic>))
      .toList(),
  hasMore: json['hasMore'] as bool,
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$PartyPageToJson(_PartyPage instance) =>
    <String, dynamic>{
      'items': instance.items,
      'hasMore': instance.hasMore,
      'nextCursor': instance.nextCursor,
    };
