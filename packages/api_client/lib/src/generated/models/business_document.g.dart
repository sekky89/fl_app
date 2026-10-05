// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_document.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BusinessDocument _$BusinessDocumentFromJson(Map<String, dynamic> json) =>
    _BusinessDocument(
      documentId: json['documentId'] as String,
      type: BusinessDocumentType.fromJson(json['type'] as String),
      status: BusinessDocumentStatus.fromJson(json['status'] as String),
      issuerSiteId: json['issuerSiteId'] as String?,
      counterpartySiteId: json['counterpartySiteId'] as String?,
      lines: (json['lines'] as List<dynamic>)
          .map((e) => BusinessDocumentLine.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BusinessDocumentToJson(_BusinessDocument instance) =>
    <String, dynamic>{
      'documentId': instance.documentId,
      'type': _$BusinessDocumentTypeEnumMap[instance.type]!,
      'status': _$BusinessDocumentStatusEnumMap[instance.status]!,
      'issuerSiteId': instance.issuerSiteId,
      'counterpartySiteId': instance.counterpartySiteId,
      'lines': instance.lines,
    };

const _$BusinessDocumentTypeEnumMap = {
  BusinessDocumentType.receipt: 'receipt',
  BusinessDocumentType.shipment: 'shipment',
  BusinessDocumentType.$unknown: r'$unknown',
};

const _$BusinessDocumentStatusEnumMap = {
  BusinessDocumentStatus.draft: 'draft',
  BusinessDocumentStatus.issued: 'issued',
  BusinessDocumentStatus.$unknown: r'$unknown',
};
