// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'create_location_request_kind.dart';

part 'create_location_request.freezed.dart';
part 'create_location_request.g.dart';

@Freezed()
abstract class CreateLocationRequest with _$CreateLocationRequest {
  const factory CreateLocationRequest({
    required String warehouseId,
    required String? parentLocationId,
    required String code,
    required String name,
    required CreateLocationRequestKind kind,
    required bool active,
  }) = _CreateLocationRequest;
  
  factory CreateLocationRequest.fromJson(Map<String, Object?> json) => _$CreateLocationRequestFromJson(json);
}
