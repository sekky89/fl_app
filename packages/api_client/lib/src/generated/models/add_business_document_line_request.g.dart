// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_business_document_line_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AddBusinessDocumentLineRequest _$AddBusinessDocumentLineRequestFromJson(
  Map<String, dynamic> json,
) => _AddBusinessDocumentLineRequest(
  clientOperationId: json['clientOperationId'] as String,
  lineNo: (json['lineNo'] as num).toInt(),
  ownerPartyId: json['ownerPartyId'] as String,
  productId: json['productId'] as String,
  quantity: json['quantity'] as String,
);

Map<String, dynamic> _$AddBusinessDocumentLineRequestToJson(
  _AddBusinessDocumentLineRequest instance,
) => <String, dynamic>{
  'clientOperationId': instance.clientOperationId,
  'lineNo': instance.lineNo,
  'ownerPartyId': instance.ownerPartyId,
  'productId': instance.productId,
  'quantity': instance.quantity,
};
