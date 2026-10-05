// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_product_identifier_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateProductIdentifierRequest _$UpdateProductIdentifierRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateProductIdentifierRequest(
  productId: json['productId'] as String?,
  scheme: json['scheme'] as String?,
  code: json['code'] as String?,
  scopePartyId: json['scopePartyId'] as String?,
);

Map<String, dynamic> _$UpdateProductIdentifierRequestToJson(
  _UpdateProductIdentifierRequest instance,
) => <String, dynamic>{
  'productId': instance.productId,
  'scheme': instance.scheme,
  'code': instance.code,
  'scopePartyId': instance.scopePartyId,
};
