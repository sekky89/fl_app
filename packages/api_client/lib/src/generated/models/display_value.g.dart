// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'display_value.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DisplayValue _$DisplayValueFromJson(Map<String, dynamic> json) =>
    _DisplayValue(
      fieldId: json['fieldId'] as String,
      label: LocalizedText.fromJson(json['label'] as Map<String, dynamic>),
      value: json['value'] as String,
    );

Map<String, dynamic> _$DisplayValueToJson(_DisplayValue instance) =>
    <String, dynamic>{
      'fieldId': instance.fieldId,
      'label': instance.label,
      'value': instance.value,
    };
