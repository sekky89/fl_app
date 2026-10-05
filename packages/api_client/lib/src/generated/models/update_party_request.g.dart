// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_party_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdatePartyRequest _$UpdatePartyRequestFromJson(Map<String, dynamic> json) =>
    _UpdatePartyRequest(
      code: json['code'] as String?,
      name: json['name'] as String?,
      roles: (json['roles'] as List<dynamic>?)
          ?.map((e) => UpdatePartyRequestRoles.fromJson(e as String))
          .toList(),
      active: json['active'] as bool?,
    );

Map<String, dynamic> _$UpdatePartyRequestToJson(_UpdatePartyRequest instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'roles': instance.roles
          ?.map((e) => _$UpdatePartyRequestRolesEnumMap[e]!)
          .toList(),
      'active': instance.active,
    };

const _$UpdatePartyRequestRolesEnumMap = {
  UpdatePartyRequestRoles.ownOrganization: 'own_organization',
  UpdatePartyRequestRoles.stockOwner: 'stock_owner',
  UpdatePartyRequestRoles.supplier: 'supplier',
  UpdatePartyRequestRoles.customer: 'customer',
  UpdatePartyRequestRoles.$unknown: r'$unknown',
};
