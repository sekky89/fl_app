// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_category.freezed.dart';
part 'item_category.g.dart';

/// Initial design for m_item_categories; attributes and HTTP operations are deferred.
@Freezed()
abstract class ItemCategory with _$ItemCategory {
  const factory ItemCategory({required int id}) = _ItemCategory;

  factory ItemCategory.fromJson(Map<String, Object?> json) => _$ItemCategoryFromJson(json);
}
