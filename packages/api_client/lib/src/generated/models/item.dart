// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'item_weight_type.dart';

part 'item.freezed.dart';
part 'item.g.dart';

/// Initial design for m_items; attributes and HTTP operations are deferred.
@Freezed()
abstract class Item with _$Item {
  const factory Item({
    required int itemCategoryId,
    required String code,

    /// Fixed-weight or variable-weight item.
    required ItemWeightType weightType,
    required int id,
  }) = _Item;

  factory Item.fromJson(Map<String, Object?> json) => _$ItemFromJson(json);
}
