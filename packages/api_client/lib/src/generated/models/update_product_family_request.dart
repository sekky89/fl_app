// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_product_family_request.freezed.dart';
part 'update_product_family_request.g.dart';

@Freezed()
abstract class UpdateProductFamilyRequest with _$UpdateProductFamilyRequest {
  const factory UpdateProductFamilyRequest({
    String? code,
    String? name,
    bool? active,
  }) = _UpdateProductFamilyRequest;
  
  factory UpdateProductFamilyRequest.fromJson(Map<String, Object?> json) => _$UpdateProductFamilyRequestFromJson(json);
}
