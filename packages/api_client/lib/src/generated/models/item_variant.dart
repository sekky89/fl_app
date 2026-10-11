// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_variant.freezed.dart';
part 'item_variant.g.dart';

/// Initial design for m_item_variants; variants belong to an item package. Remaining attributes and HTTP operations are deferred.
@Freezed()
abstract class ItemVariant with _$ItemVariant {
  const factory ItemVariant({
    required int id,
    required int itemPackageId,
    required String? origin,
    required String? specification,
  }) = _ItemVariant;

  factory ItemVariant.fromJson(Map<String, Object?> json) => _$ItemVariantFromJson(json);
}
