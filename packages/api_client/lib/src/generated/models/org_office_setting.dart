// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'org_office_setting.freezed.dart';
part 'org_office_setting.g.dart';

/// Initial design for s_org_offices; HTTP operations are deferred.
@Freezed()
abstract class OrgOfficeSetting with _$OrgOfficeSetting {
  const factory OrgOfficeSetting({
    required int id,
    required int orgOfficeId,
    required String code,
    required String value,
  }) = _OrgOfficeSetting;

  factory OrgOfficeSetting.fromJson(Map<String, Object?> json) => _$OrgOfficeSettingFromJson(json);
}
