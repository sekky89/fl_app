// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'positive_decimal.dart';

part 'create_package_content_request.freezed.dart';
part 'create_package_content_request.g.dart';

@Freezed()
abstract class CreatePackageContentRequest with _$CreatePackageContentRequest {
  const factory CreatePackageContentRequest({
    required String parentProductId,
    required String childProductId,
    required PositiveDecimal quantity,
  }) = _CreatePackageContentRequest;
  
  factory CreatePackageContentRequest.fromJson(Map<String, Object?> json) => _$CreatePackageContentRequestFromJson(json);
}
