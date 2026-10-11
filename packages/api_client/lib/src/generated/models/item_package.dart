// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_package.freezed.dart';
part 'item_package.g.dart';

/// Initial design for m_item_packages; remaining attributes and HTTP operations are deferred.
@Freezed()
abstract class ItemPackage with _$ItemPackage {
  const factory ItemPackage({
    required int id,
    required int itemId,
    required int packageUnitId,

    /// Content quantity per package; fractional values are forbidden.
    required int packageQuantity,
    required int contentUnitId,
    required String? janCode,
    required String? itfCode,
    required String? gtin,
  }) = _ItemPackage;

  factory ItemPackage.fromJson(Map<String, Object?> json) => _$ItemPackageFromJson(json);
}
