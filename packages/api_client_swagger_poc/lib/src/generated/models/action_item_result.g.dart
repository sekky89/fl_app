// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_item_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActionItemResult _$ActionItemResultFromJson(Map<String, dynamic> json) =>
    _ActionItemResult(
      itemId: json['itemId'] as String,
      state: ActionItemResultState.fromJson(json['state'] as String),
      newVersion: json['newVersion'] as String?,
      errorCode: json['errorCode'] as String?,
    );

Map<String, dynamic> _$ActionItemResultToJson(_ActionItemResult instance) =>
    <String, dynamic>{
      'itemId': instance.itemId,
      'state': _$ActionItemResultStateEnumMap[instance.state]!,
      'newVersion': instance.newVersion,
      'errorCode': instance.errorCode,
    };

const _$ActionItemResultStateEnumMap = {
  ActionItemResultState.completed: 'completed',
  ActionItemResultState.failed: 'failed',
  ActionItemResultState.$unknown: r'$unknown',
};
