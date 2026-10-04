// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LocationPage _$LocationPageFromJson(Map<String, dynamic> json) =>
    _LocationPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => Location.fromJson(e as Map<String, dynamic>))
          .toList(),
      hasMore: json['hasMore'] as bool,
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$LocationPageToJson(_LocationPage instance) =>
    <String, dynamic>{
      'items': instance.items,
      'hasMore': instance.hasMore,
      'nextCursor': instance.nextCursor,
    };
