// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_execution_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActionExecutionRequest _$ActionExecutionRequestFromJson(
  Map<String, dynamic> json,
) => _ActionExecutionRequest(
  clientOperationId: json['clientOperationId'] as String,
  step1ItemId: json['step1ItemId'] as String,
  targets: (json['targets'] as List<dynamic>)
      .map((e) => ActionTarget.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ActionExecutionRequestToJson(
  _ActionExecutionRequest instance,
) => <String, dynamic>{
  'clientOperationId': instance.clientOperationId,
  'step1ItemId': instance.step1ItemId,
  'targets': instance.targets,
};
