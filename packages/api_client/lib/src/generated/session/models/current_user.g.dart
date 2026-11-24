// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentUser _$CurrentUserFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['userId', 'displayName'],
    requiredKeys: const ['userId', 'displayName'],
    disallowNullValues: const ['userId', 'displayName'],
  );
  return CurrentUser(userId: json['userId'] as String, displayName: json['displayName'] as String);
}

Map<String, dynamic> _$CurrentUserToJson(CurrentUser instance) => <String, dynamic>{
  'userId': instance.userId,
  'displayName': instance.displayName,
};
