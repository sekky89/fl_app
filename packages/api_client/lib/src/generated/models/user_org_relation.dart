// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_org_relation.freezed.dart';
part 'user_org_relation.g.dart';

/// Initial design for m_user_org_relations; attributes and HTTP operations are deferred.
@Freezed()
abstract class UserOrgRelation with _$UserOrgRelation {
  const factory UserOrgRelation({required int id, required int orgId, required int userId}) = _UserOrgRelation;

  factory UserOrgRelation.fromJson(Map<String, Object?> json) => _$UserOrgRelationFromJson(json);
}
