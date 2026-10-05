// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_product_family_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateProductFamilyRequest _$UpdateProductFamilyRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateProductFamilyRequest(
  code: json['code'] as String?,
  name: json['name'] as String?,
  active: json['active'] as bool?,
);

Map<String, dynamic> _$UpdateProductFamilyRequestToJson(
  _UpdateProductFamilyRequest instance,
) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'active': instance.active,
};
