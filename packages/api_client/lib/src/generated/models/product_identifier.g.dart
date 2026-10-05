// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_identifier.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductIdentifier _$ProductIdentifierFromJson(Map<String, dynamic> json) =>
    _ProductIdentifier(
      productIdentifierId: json['productIdentifierId'] as String,
      productId: json['productId'] as String,
      scheme: json['scheme'] as String,
      code: json['code'] as String,
      scopePartyId: json['scopePartyId'] as String?,
    );

Map<String, dynamic> _$ProductIdentifierToJson(_ProductIdentifier instance) =>
    <String, dynamic>{
      'productIdentifierId': instance.productIdentifierId,
      'productId': instance.productId,
      'scheme': instance.scheme,
      'code': instance.code,
      'scopePartyId': instance.scopePartyId,
    };
