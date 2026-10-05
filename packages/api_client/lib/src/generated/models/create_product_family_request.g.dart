// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_product_family_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateProductFamilyRequest _$CreateProductFamilyRequestFromJson(
  Map<String, dynamic> json,
) => _CreateProductFamilyRequest(
  code: json['code'] as String,
  name: json['name'] as String,
  active: json['active'] as bool,
);

Map<String, dynamic> _$CreateProductFamilyRequestToJson(
  _CreateProductFamilyRequest instance,
) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'active': instance.active,
};
