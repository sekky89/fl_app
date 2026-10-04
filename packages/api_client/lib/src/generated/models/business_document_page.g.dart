// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_document_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BusinessDocumentPage _$BusinessDocumentPageFromJson(
  Map<String, dynamic> json,
) => _BusinessDocumentPage(
  items: (json['items'] as List<dynamic>)
      .map((e) => BusinessDocument.fromJson(e as Map<String, dynamic>))
      .toList(),
  hasMore: json['hasMore'] as bool,
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$BusinessDocumentPageToJson(
  _BusinessDocumentPage instance,
) => <String, dynamic>{
  'items': instance.items,
  'hasMore': instance.hasMore,
  'nextCursor': instance.nextCursor,
};
