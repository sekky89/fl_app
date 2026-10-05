// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'positive_decimal.dart';

part 'business_document_line.freezed.dart';
part 'business_document_line.g.dart';

@Freezed()
abstract class BusinessDocumentLine with _$BusinessDocumentLine {
  const factory BusinessDocumentLine({
    required String documentLineId,
    required int lineNo,
    required String ownerPartyId,
    required String productId,
    required PositiveDecimal quantity,
  }) = _BusinessDocumentLine;
  
  factory BusinessDocumentLine.fromJson(Map<String, Object?> json) => _$BusinessDocumentLineFromJson(json);
}
