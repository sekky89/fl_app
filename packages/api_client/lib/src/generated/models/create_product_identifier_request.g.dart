// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_product_identifier_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateProductIdentifierRequest _$CreateProductIdentifierRequestFromJson(
  Map<String, dynamic> json,
) => _CreateProductIdentifierRequest(
  productId: json['productId'] as String,
  scheme: json['scheme'] as String,
  code: json['code'] as String,
  scopePartyId: json['scopePartyId'] as String?,
);

Map<String, dynamic> _$CreateProductIdentifierRequestToJson(
  _CreateProductIdentifierRequest instance,
) => <String, dynamic>{
  'productId': instance.productId,
  'scheme': instance.scheme,
  'code': instance.code,
  'scopePartyId': instance.scopePartyId,
};
