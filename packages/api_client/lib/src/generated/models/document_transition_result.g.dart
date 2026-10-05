// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_transition_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DocumentTransitionResult _$DocumentTransitionResultFromJson(
  Map<String, dynamic> json,
) => _DocumentTransitionResult(
  documentId: json['documentId'] as String,
  status: DocumentTransitionResultStatus.fromJson(json['status'] as String),
);

Map<String, dynamic> _$DocumentTransitionResultToJson(
  _DocumentTransitionResult instance,
) => <String, dynamic>{
  'documentId': instance.documentId,
  'status': _$DocumentTransitionResultStatusEnumMap[instance.status]!,
};

const _$DocumentTransitionResultStatusEnumMap = {
  DocumentTransitionResultStatus.issued: 'issued',
  DocumentTransitionResultStatus.$unknown: r'$unknown',
};
