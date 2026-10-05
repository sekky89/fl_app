// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'business_document_line.dart';
import 'business_document_status.dart';
import 'business_document_type.dart';

part 'business_document.freezed.dart';
part 'business_document.g.dart';

@Freezed()
abstract class BusinessDocument with _$BusinessDocument {
  const factory BusinessDocument({
    required String documentId,
    required BusinessDocumentType type,
    required BusinessDocumentStatus status,
    required String? issuerSiteId,
    required String? counterpartySiteId,
    required List<BusinessDocumentLine> lines,
  }) = _BusinessDocument;
  
  factory BusinessDocument.fromJson(Map<String, Object?> json) => _$BusinessDocumentFromJson(json);
}
