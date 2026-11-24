// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_candidate_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogisticsCandidatePage _$LogisticsCandidatePageFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['items', 'nextAfterId'],
    requiredKeys: const ['items', 'nextAfterId'],
    disallowNullValues: const ['items'],
  );
  return LogisticsCandidatePage(
    items: (json['items'] as List<dynamic>).map((e) => LogisticsCandidate.fromJson(e as Map<String, dynamic>)).toList(),
    nextAfterId: LogisticsCandidatePage._read_nextAfterId(json['nextAfterId']),
  );
}

Map<String, dynamic> _$LogisticsCandidatePageToJson(LogisticsCandidatePage instance) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextAfterId': LogisticsCandidatePage._write_nextAfterId(instance.nextAfterId),
};
