// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'code.freezed.dart';
part 'code.g.dart';

/// Initial design for m_codes; remaining attributes and HTTP operations are deferred.
@Freezed()
abstract class Code with _$Code {
  const factory Code({required int id, required int codeTypeId, required String code, required String name}) = _Code;

  factory Code.fromJson(Map<String, Object?> json) => _$CodeFromJson(json);
}
