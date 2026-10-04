// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'product_family.dart';

part 'product_family_page.freezed.dart';
part 'product_family_page.g.dart';

@Freezed()
abstract class ProductFamilyPage with _$ProductFamilyPage {
  const factory ProductFamilyPage({
    required List<ProductFamily> items,
    required bool hasMore,
    String? nextCursor,
  }) = _ProductFamilyPage;
  
  factory ProductFamilyPage.fromJson(Map<String, Object?> json) => _$ProductFamilyPageFromJson(json);
}
