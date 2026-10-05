// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_product_request.freezed.dart';
part 'create_product_request.g.dart';

@Freezed()
abstract class CreateProductRequest with _$CreateProductRequest {
  const factory CreateProductRequest({
    required String productFamilyId,
    required String code,
    required String name,
    required String packageKind,
    required String unitLabel,
    required int quantityScale,
    required bool active,
  }) = _CreateProductRequest;
  
  factory CreateProductRequest.fromJson(Map<String, Object?> json) => _$CreateProductRequestFromJson(json);
}
