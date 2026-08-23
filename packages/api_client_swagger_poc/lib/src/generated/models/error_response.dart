// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'error_parameter.dart';

part 'error_response.freezed.dart';
part 'error_response.g.dart';

@Freezed()
abstract class ErrorResponse with _$ErrorResponse {
  const factory ErrorResponse({
    required String errorId,
    required String code,
    required List<ErrorParameter> parameters,
    required bool retryable,
  }) = _ErrorResponse;

  factory ErrorResponse.fromJson(Map<String, Object?> json) =>
      _$ErrorResponseFromJson(json);
}
