// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'code_type.freezed.dart';
part 'code_type.g.dart';

/// Initial design for m_code_types; remaining attributes and HTTP operations are deferred.
@Freezed()
abstract class CodeType with _$CodeType {
  const factory CodeType({
    required int id,
    required String code,
    required String name,
    required int? parentCodeTypeId,
  }) = _CodeType;

  factory CodeType.fromJson(Map<String, Object?> json) => _$CodeTypeFromJson(json);
}
