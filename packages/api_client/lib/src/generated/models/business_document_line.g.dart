// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_document_line.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BusinessDocumentLine _$BusinessDocumentLineFromJson(
  Map<String, dynamic> json,
) => _BusinessDocumentLine(
  documentLineId: json['documentLineId'] as String,
  lineNo: (json['lineNo'] as num).toInt(),
  ownerPartyId: json['ownerPartyId'] as String,
  productId: json['productId'] as String,
  quantity: json['quantity'] as String,
);

Map<String, dynamic> _$BusinessDocumentLineToJson(
  _BusinessDocumentLine instance,
) => <String, dynamic>{
  'documentLineId': instance.documentLineId,
  'lineNo': instance.lineNo,
  'ownerPartyId': instance.ownerPartyId,
  'productId': instance.productId,
  'quantity': instance.quantity,
};
