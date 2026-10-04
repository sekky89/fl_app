// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkResult _$WorkResultFromJson(Map<String, dynamic> json) => _WorkResult(
  resultId: json['resultId'] as String,
  workLineId: json['workLineId'] as String,
  quantity: json['quantity'] as String,
  performedAt: DateTime.parse(json['performedAt'] as String),
  postingId: json['postingId'] as String,
);

Map<String, dynamic> _$WorkResultToJson(_WorkResult instance) =>
    <String, dynamic>{
      'resultId': instance.resultId,
      'workLineId': instance.workLineId,
      'quantity': instance.quantity,
      'performedAt': instance.performedAt.toIso8601String(),
      'postingId': instance.postingId,
    };
