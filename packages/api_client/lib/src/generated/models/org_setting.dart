// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'org_setting.freezed.dart';
part 'org_setting.g.dart';

/// Initial design for s_orgs; HTTP operations are deferred.
@Freezed()
abstract class OrgSetting with _$OrgSetting {
  const factory OrgSetting({required int id, required int orgId, required String code, required String value}) =
      _OrgSetting;

  factory OrgSetting.fromJson(Map<String, Object?> json) => _$OrgSettingFromJson(json);
}
