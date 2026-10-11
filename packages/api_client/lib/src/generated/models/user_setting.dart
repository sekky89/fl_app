// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_setting.freezed.dart';
part 'user_setting.g.dart';

/// Initial design for s_users; HTTP operations are deferred.
@Freezed()
abstract class UserSetting with _$UserSetting {
  const factory UserSetting({required int id, required int userId, required String code, required String value}) =
      _UserSetting;

  factory UserSetting.fromJson(Map<String, Object?> json) => _$UserSettingFromJson(json);
}
