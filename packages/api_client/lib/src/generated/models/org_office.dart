// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'org_office.freezed.dart';
part 'org_office.g.dart';

/// Initial design for m_org_offices; remaining attributes and HTTP operations are deferred.
@Freezed()
abstract class OrgOffice with _$OrgOffice {
  const factory OrgOffice({required int id, required int orgId, required String code, required String name}) =
      _OrgOffice;

  factory OrgOffice.fromJson(Map<String, Object?> json) => _$OrgOfficeFromJson(json);
}
