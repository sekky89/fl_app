// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_candidate_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LogisticsCandidatePage _$LogisticsCandidatePageFromJson(Map<String, dynamic> json) => _LogisticsCandidatePage(
  items: (json['items'] as List<dynamic>).map((e) => LogisticsCandidate.fromJson(e as Map<String, dynamic>)).toList(),
  nextAfterId: (json['nextAfterId'] as num?)?.toInt(),
);

Map<String, dynamic> _$LogisticsCandidatePageToJson(_LogisticsCandidatePage instance) => <String, dynamic>{
  'items': instance.items,
  'nextAfterId': instance.nextAfterId,
};
