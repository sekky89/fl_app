// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'create_business_document_request_type.dart';

part 'create_business_document_request.freezed.dart';
part 'create_business_document_request.g.dart';

@Freezed()
abstract class CreateBusinessDocumentRequest with _$CreateBusinessDocumentRequest {
  const factory CreateBusinessDocumentRequest({
    required String clientOperationId,
    required CreateBusinessDocumentRequestType type,
    required String? issuerSiteId,
    required String? counterpartySiteId,
  }) = _CreateBusinessDocumentRequest;
  
  factory CreateBusinessDocumentRequest.fromJson(Map<String, Object?> json) => _$CreateBusinessDocumentRequestFromJson(json);
}
