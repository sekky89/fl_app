// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_setting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserSetting _$UserSettingFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'userId', 'code', 'value'],
    requiredKeys: const ['id', 'userId', 'code', 'value'],
    disallowNullValues: const ['id', 'userId', 'code', 'value'],
  );
  return UserSetting(
    id: UserSetting._read_id(json['id']),
    userId: UserSetting._read_userId(json['userId']),
    code: json['code'] as String,
    value: json['value'] as String,
  );
}

Map<String, dynamic> _$UserSettingToJson(UserSetting instance) => <String, dynamic>{
  'id': ?UserSetting._write_id(instance.id),
  'userId': ?UserSetting._write_userId(instance.userId),
  'code': instance.code,
  'value': instance.value,
};
