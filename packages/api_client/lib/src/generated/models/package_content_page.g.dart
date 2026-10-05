// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'package_content_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PackageContentPage _$PackageContentPageFromJson(Map<String, dynamic> json) =>
    _PackageContentPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => PackageContent.fromJson(e as Map<String, dynamic>))
          .toList(),
      hasMore: json['hasMore'] as bool,
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$PackageContentPageToJson(_PackageContentPage instance) =>
    <String, dynamic>{
      'items': instance.items,
      'hasMore': instance.hasMore,
      'nextCursor': instance.nextCursor,
    };
