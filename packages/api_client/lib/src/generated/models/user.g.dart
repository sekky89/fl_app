// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'orgId'],
    requiredKeys: const ['id', 'orgId'],
    disallowNullValues: const ['id', 'orgId'],
  );
  return User(id: User._read_id(json['id']), orgId: User._read_orgId(json['orgId']));
}

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': ?User._write_id(instance.id),
  'orgId': ?User._write_orgId(instance.orgId),
};
