// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'package_content.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PackageContent _$PackageContentFromJson(Map<String, dynamic> json) =>
    _PackageContent(
      parentProductId: json['parentProductId'] as String,
      childProductId: json['childProductId'] as String,
      quantity: json['quantity'] as String,
    );

Map<String, dynamic> _$PackageContentToJson(_PackageContent instance) =>
    <String, dynamic>{
      'parentProductId': instance.parentProductId,
      'childProductId': instance.childProductId,
      'quantity': instance.quantity,
    };
