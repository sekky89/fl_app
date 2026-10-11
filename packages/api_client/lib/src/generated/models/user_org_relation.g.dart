// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_org_relation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserOrgRelation _$UserOrgRelationFromJson(Map<String, dynamic> json) => _UserOrgRelation(
  id: (json['id'] as num).toInt(),
  orgId: (json['orgId'] as num).toInt(),
  userId: (json['userId'] as num).toInt(),
);

Map<String, dynamic> _$UserOrgRelationToJson(_UserOrgRelation instance) => <String, dynamic>{
  'id': instance.id,
  'orgId': instance.orgId,
  'userId': instance.userId,
};
