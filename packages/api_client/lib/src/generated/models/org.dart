// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'org.freezed.dart';
part 'org.g.dart';

/// Initial design for m_orgs; remaining attributes and HTTP operations are deferred.
@Freezed()
abstract class Org with _$Org {
  const factory Org({required int id, required String code, required String name}) = _Org;

  factory Org.fromJson(Map<String, Object?> json) => _$OrgFromJson(json);
}
