// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_product_request.freezed.dart';
part 'update_product_request.g.dart';

@Freezed()
abstract class UpdateProductRequest with _$UpdateProductRequest {
  const factory UpdateProductRequest({
    String? productFamilyId,
    String? code,
    String? name,
    String? packageKind,
    String? unitLabel,
    int? quantityScale,
    bool? active,
  }) = _UpdateProductRequest;
  
  factory UpdateProductRequest.fromJson(Map<String, Object?> json) => _$UpdateProductRequestFromJson(json);
}
