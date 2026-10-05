// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_business_document_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateBusinessDocumentRequest _$CreateBusinessDocumentRequestFromJson(
  Map<String, dynamic> json,
) => _CreateBusinessDocumentRequest(
  clientOperationId: json['clientOperationId'] as String,
  type: CreateBusinessDocumentRequestType.fromJson(json['type'] as String),
  issuerSiteId: json['issuerSiteId'] as String?,
  counterpartySiteId: json['counterpartySiteId'] as String?,
);

Map<String, dynamic> _$CreateBusinessDocumentRequestToJson(
  _CreateBusinessDocumentRequest instance,
) => <String, dynamic>{
  'clientOperationId': instance.clientOperationId,
  'type': _$CreateBusinessDocumentRequestTypeEnumMap[instance.type]!,
  'issuerSiteId': instance.issuerSiteId,
  'counterpartySiteId': instance.counterpartySiteId,
};

const _$CreateBusinessDocumentRequestTypeEnumMap = {
  CreateBusinessDocumentRequestType.receipt: 'receipt',
  CreateBusinessDocumentRequestType.shipment: 'shipment',
  CreateBusinessDocumentRequestType.$unknown: r'$unknown',
};
