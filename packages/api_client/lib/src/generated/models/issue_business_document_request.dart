// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'issue_business_document_request.freezed.dart';
part 'issue_business_document_request.g.dart';

@Freezed()
abstract class IssueBusinessDocumentRequest with _$IssueBusinessDocumentRequest {
  const factory IssueBusinessDocumentRequest({
    required String clientOperationId,
  }) = _IssueBusinessDocumentRequest;
  
  factory IssueBusinessDocumentRequest.fromJson(Map<String, Object?> json) => _$IssueBusinessDocumentRequestFromJson(json);
}
