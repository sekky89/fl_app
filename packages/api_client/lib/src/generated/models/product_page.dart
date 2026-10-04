// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'product.dart';

part 'product_page.freezed.dart';
part 'product_page.g.dart';

@Freezed()
abstract class ProductPage with _$ProductPage {
  const factory ProductPage({
    required List<Product> items,
    required bool hasMore,
    String? nextCursor,
  }) = _ProductPage;
  
  factory ProductPage.fromJson(Map<String, Object?> json) => _$ProductPageFromJson(json);
}
