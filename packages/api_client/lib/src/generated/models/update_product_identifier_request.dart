// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_product_identifier_request.freezed.dart';
part 'update_product_identifier_request.g.dart';

@Freezed()
abstract class UpdateProductIdentifierRequest with _$UpdateProductIdentifierRequest {
  const factory UpdateProductIdentifierRequest({
    String? productId,
    String? scheme,
    String? code,
    String? scopePartyId,
  }) = _UpdateProductIdentifierRequest;
  
  factory UpdateProductIdentifierRequest.fromJson(Map<String, Object?> json) => _$UpdateProductIdentifierRequestFromJson(json);
}
