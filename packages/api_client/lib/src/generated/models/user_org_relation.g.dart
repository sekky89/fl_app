// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_org_relation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserOrgRelation _$UserOrgRelationFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'orgId', 'userId'],
    requiredKeys: const ['id', 'orgId', 'userId'],
    disallowNullValues: const ['id', 'orgId', 'userId'],
  );
  return UserOrgRelation(
    id: UserOrgRelation._read_id(json['id']),
    orgId: UserOrgRelation._read_orgId(json['orgId']),
    userId: UserOrgRelation._read_userId(json['userId']),
  );
}

Map<String, dynamic> _$UserOrgRelationToJson(UserOrgRelation instance) => <String, dynamic>{
  'id': ?UserOrgRelation._write_id(instance.id),
  'orgId': ?UserOrgRelation._write_orgId(instance.orgId),
  'userId': ?UserOrgRelation._write_userId(instance.userId),
};
