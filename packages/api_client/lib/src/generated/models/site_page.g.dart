// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'site_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SitePage _$SitePageFromJson(Map<String, dynamic> json) => _SitePage(
  items: (json['items'] as List<dynamic>)
      .map((e) => Site.fromJson(e as Map<String, dynamic>))
      .toList(),
  hasMore: json['hasMore'] as bool,
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$SitePageToJson(_SitePage instance) => <String, dynamic>{
  'items': instance.items,
  'hasMore': instance.hasMore,
  'nextCursor': instance.nextCursor,
};
