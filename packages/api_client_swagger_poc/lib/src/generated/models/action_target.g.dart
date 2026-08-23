// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_target.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActionTarget _$ActionTargetFromJson(Map<String, dynamic> json) =>
    _ActionTarget(
      itemId: json['itemId'] as String,
      expectedVersion: json['expectedVersion'] as String,
      inputs: (json['inputs'] as List<dynamic>)
          .map((e) => ActionInput.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ActionTargetToJson(_ActionTarget instance) =>
    <String, dynamic>{
      'itemId': instance.itemId,
      'expectedVersion': instance.expectedVersion,
      'inputs': instance.inputs,
    };
