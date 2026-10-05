// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_family.freezed.dart';
part 'product_family.g.dart';

@Freezed()
abstract class ProductFamily with _$ProductFamily {
  const factory ProductFamily({
    required String productFamilyId,
    required String code,
    required String name,
    required bool active,
  }) = _ProductFamily;
  
  factory ProductFamily.fromJson(Map<String, Object?> json) => _$ProductFamilyFromJson(json);
}
