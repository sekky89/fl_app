// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'error_parameter.dart';
import 'field_error.dart';

part 'validation_error_response.freezed.dart';
part 'validation_error_response.g.dart';

@Freezed()
abstract class ValidationErrorResponse with _$ValidationErrorResponse {
  const factory ValidationErrorResponse({
    required String errorId,
    required String code,
    required List<ErrorParameter> parameters,
    required bool retryable,
    required List<FieldError> fieldErrors,
  }) = _ValidationErrorResponse;

  factory ValidationErrorResponse.fromJson(Map<String, Object?> json) =>
      _$ValidationErrorResponseFromJson(json);
}
