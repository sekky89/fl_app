// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_party_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreatePartyRequest _$CreatePartyRequestFromJson(Map<String, dynamic> json) =>
    _CreatePartyRequest(
      code: json['code'] as String,
      name: json['name'] as String,
      roles: (json['roles'] as List<dynamic>)
          .map((e) => CreatePartyRequestRoles.fromJson(e as String))
          .toList(),
      active: json['active'] as bool,
    );

Map<String, dynamic> _$CreatePartyRequestToJson(_CreatePartyRequest instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'roles': instance.roles
          .map((e) => _$CreatePartyRequestRolesEnumMap[e]!)
          .toList(),
      'active': instance.active,
    };

const _$CreatePartyRequestRolesEnumMap = {
  CreatePartyRequestRoles.ownOrganization: 'own_organization',
  CreatePartyRequestRoles.stockOwner: 'stock_owner',
  CreatePartyRequestRoles.supplier: 'supplier',
  CreatePartyRequestRoles.customer: 'customer',
  CreatePartyRequestRoles.$unknown: r'$unknown',
};
