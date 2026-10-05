// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_package_content_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreatePackageContentRequest _$CreatePackageContentRequestFromJson(
  Map<String, dynamic> json,
) => _CreatePackageContentRequest(
  parentProductId: json['parentProductId'] as String,
  childProductId: json['childProductId'] as String,
  quantity: json['quantity'] as String,
);

Map<String, dynamic> _$CreatePackageContentRequestToJson(
  _CreatePackageContentRequest instance,
) => <String, dynamic>{
  'parentProductId': instance.parentProductId,
  'childProductId': instance.childProductId,
  'quantity': instance.quantity,
};
