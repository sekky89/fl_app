// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_product_family_request.freezed.dart';
part 'create_product_family_request.g.dart';

@Freezed()
abstract class CreateProductFamilyRequest with _$CreateProductFamilyRequest {
  const factory CreateProductFamilyRequest({
    required String code,
    required String name,
    required bool active,
  }) = _CreateProductFamilyRequest;
  
  factory CreateProductFamilyRequest.fromJson(Map<String, Object?> json) => _$CreateProductFamilyRequestFromJson(json);
}
