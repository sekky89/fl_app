// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_reference.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ItemReference _$ItemReferenceFromJson(Map<String, dynamic> json) =>
    _ItemReference(
      itemId: json['itemId'] as String,
      version: json['version'] as String,
      title: json['title'] as String,
    );

Map<String, dynamic> _$ItemReferenceToJson(_ItemReference instance) =>
    <String, dynamic>{
      'itemId': instance.itemId,
      'version': instance.version,
      'title': instance.title,
    };
