// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'step1_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Step1Item _$Step1ItemFromJson(Map<String, dynamic> json) => _Step1Item(
  itemId: json['itemId'] as String,
  version: json['version'] as String,
  title: json['title'] as String,
  status: json['status'] as String,
  displayValues: (json['displayValues'] as List<dynamic>)
      .map((e) => DisplayValue.fromJson(e as Map<String, dynamic>))
      .toList(),
  subtitle: json['subtitle'] as String?,
);

Map<String, dynamic> _$Step1ItemToJson(_Step1Item instance) =>
    <String, dynamic>{
      'itemId': instance.itemId,
      'version': instance.version,
      'title': instance.title,
      'status': instance.status,
      'displayValues': instance.displayValues,
      'subtitle': instance.subtitle,
    };
