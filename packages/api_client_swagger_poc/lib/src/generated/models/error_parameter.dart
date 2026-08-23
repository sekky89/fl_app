// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'error_parameter.freezed.dart';
part 'error_parameter.g.dart';

@Freezed()
abstract class ErrorParameter with _$ErrorParameter {
  const factory ErrorParameter({
    required String name,
    required String value,
  }) = _ErrorParameter;
  
  factory ErrorParameter.fromJson(Map<String, Object?> json) => _$ErrorParameterFromJson(json);
}
