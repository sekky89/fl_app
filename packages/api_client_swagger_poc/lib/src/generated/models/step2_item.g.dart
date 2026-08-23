// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'step2_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Step2Item _$Step2ItemFromJson(Map<String, dynamic> json) => _Step2Item(
  itemId: json['itemId'] as String,
  version: json['version'] as String,
  title: json['title'] as String,
  status: json['status'] as String,
  displayValues: (json['displayValues'] as List<dynamic>)
      .map((e) => DisplayValue.fromJson(e as Map<String, dynamic>))
      .toList(),
  availableActionIds: (json['availableActionIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  subtitle: json['subtitle'] as String?,
);

Map<String, dynamic> _$Step2ItemToJson(_Step2Item instance) =>
    <String, dynamic>{
      'itemId': instance.itemId,
      'version': instance.version,
      'title': instance.title,
      'status': instance.status,
      'displayValues': instance.displayValues,
      'availableActionIds': instance.availableActionIds,
      'subtitle': instance.subtitle,
    };
