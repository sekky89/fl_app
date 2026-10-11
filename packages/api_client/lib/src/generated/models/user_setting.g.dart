// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_setting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserSetting _$UserSettingFromJson(Map<String, dynamic> json) => _UserSetting(
  id: (json['id'] as num).toInt(),
  userId: (json['userId'] as num).toInt(),
  code: json['code'] as String,
  value: json['value'] as String,
);

Map<String, dynamic> _$UserSettingToJson(_UserSetting instance) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'code': instance.code,
  'value': instance.value,
};
