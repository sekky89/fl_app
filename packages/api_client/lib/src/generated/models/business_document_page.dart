// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'business_document.dart';

part 'business_document_page.freezed.dart';
part 'business_document_page.g.dart';

@Freezed()
abstract class BusinessDocumentPage with _$BusinessDocumentPage {
  const factory BusinessDocumentPage({
    required List<BusinessDocument> items,
    required bool hasMore,
    String? nextCursor,
  }) = _BusinessDocumentPage;
  
  factory BusinessDocumentPage.fromJson(Map<String, Object?> json) => _$BusinessDocumentPageFromJson(json);
}
