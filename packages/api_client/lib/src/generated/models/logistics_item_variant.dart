// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'logistics_item_variant.freezed.dart';
part 'logistics_item_variant.g.dart';

@Freezed()
abstract class LogisticsItemVariant with _$LogisticsItemVariant {
  const factory LogisticsItemVariant({
    required int id,
    required String itemCode,
    required String? origin,
    required String? specification,
    required int packageQuantity,
  }) = _LogisticsItemVariant;

  factory LogisticsItemVariant.fromJson(Map<String, Object?> json) => _$LogisticsItemVariantFromJson(json);
}
