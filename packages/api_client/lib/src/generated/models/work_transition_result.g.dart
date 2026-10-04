// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_transition_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkTransitionResult _$WorkTransitionResultFromJson(
  Map<String, dynamic> json,
) => _WorkTransitionResult(
  workId: json['workId'] as String,
  status: WorkTransitionResultStatus.fromJson(json['status'] as String),
);

Map<String, dynamic> _$WorkTransitionResultToJson(
  _WorkTransitionResult instance,
) => <String, dynamic>{
  'workId': instance.workId,
  'status': _$WorkTransitionResultStatusEnumMap[instance.status]!,
};

const _$WorkTransitionResultStatusEnumMap = {
  WorkTransitionResultStatus.released: 'released',
  WorkTransitionResultStatus.$unknown: r'$unknown',
};
