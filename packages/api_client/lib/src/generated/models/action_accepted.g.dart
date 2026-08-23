// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_accepted.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActionAccepted _$ActionAcceptedFromJson(Map<String, dynamic> json) =>
    _ActionAccepted(
      operationId: json['operationId'] as String,
      clientOperationId: json['clientOperationId'] as String,
      state: ActionAcceptedState.fromJson(json['state'] as String),
      acceptedAt: DateTime.parse(json['acceptedAt'] as String),
    );

Map<String, dynamic> _$ActionAcceptedToJson(_ActionAccepted instance) =>
    <String, dynamic>{
      'operationId': instance.operationId,
      'clientOperationId': instance.clientOperationId,
      'state': _$ActionAcceptedStateEnumMap[instance.state]!,
      'acceptedAt': instance.acceptedAt.toIso8601String(),
    };

const _$ActionAcceptedStateEnumMap = {
  ActionAcceptedState.accepted: 'accepted',
  ActionAcceptedState.processing: 'processing',
  ActionAcceptedState.$unknown: r'$unknown',
};
