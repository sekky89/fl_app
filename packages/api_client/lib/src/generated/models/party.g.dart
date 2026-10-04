// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'party.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Party _$PartyFromJson(Map<String, dynamic> json) => _Party(
  partyId: json['partyId'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
  roles: (json['roles'] as List<dynamic>)
      .map((e) => PartyRoles.fromJson(e as String))
      .toList(),
  active: json['active'] as bool,
);

Map<String, dynamic> _$PartyToJson(_Party instance) => <String, dynamic>{
  'partyId': instance.partyId,
  'code': instance.code,
  'name': instance.name,
  'roles': instance.roles.map((e) => _$PartyRolesEnumMap[e]!).toList(),
  'active': instance.active,
};

const _$PartyRolesEnumMap = {
  PartyRoles.ownOrganization: 'own_organization',
  PartyRoles.stockOwner: 'stock_owner',
  PartyRoles.supplier: 'supplier',
  PartyRoles.customer: 'customer',
  PartyRoles.$unknown: r'$unknown',
};
