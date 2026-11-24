// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_lot_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateLotRequest _$CreateLotRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(json, allowedKeys: const ['name']);
  return CreateLotRequest(name: json['name'] as String?);
}

Map<String, dynamic> _$CreateLotRequestToJson(CreateLotRequest instance) => <String, dynamic>{'name': ?instance.name};
