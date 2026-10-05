// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'product_identifier.dart';

part 'product_identifier_page.freezed.dart';
part 'product_identifier_page.g.dart';

@Freezed()
abstract class ProductIdentifierPage with _$ProductIdentifierPage {
  const factory ProductIdentifierPage({
    required List<ProductIdentifier> items,
    required bool hasMore,
    String? nextCursor,
  }) = _ProductIdentifierPage;
  
  factory ProductIdentifierPage.fromJson(Map<String, Object?> json) => _$ProductIdentifierPageFromJson(json);
}
