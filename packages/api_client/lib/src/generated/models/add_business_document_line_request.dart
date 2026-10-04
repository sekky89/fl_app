// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'positive_decimal.dart';

part 'add_business_document_line_request.freezed.dart';
part 'add_business_document_line_request.g.dart';

@Freezed()
abstract class AddBusinessDocumentLineRequest with _$AddBusinessDocumentLineRequest {
  const factory AddBusinessDocumentLineRequest({
    required String clientOperationId,
    required int lineNo,
    required String ownerPartyId,
    required String productId,
    required PositiveDecimal quantity,
  }) = _AddBusinessDocumentLineRequest;
  
  factory AddBusinessDocumentLineRequest.fromJson(Map<String, Object?> json) => _$AddBusinessDocumentLineRequestFromJson(json);
}
