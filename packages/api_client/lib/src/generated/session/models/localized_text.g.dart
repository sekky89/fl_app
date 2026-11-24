// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'localized_text.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocalizedText _$LocalizedTextFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['ja', 'en'],
    requiredKeys: const ['ja', 'en'],
    disallowNullValues: const ['ja', 'en'],
  );
  return LocalizedText(ja: json['ja'] as String, en: json['en'] as String);
}

Map<String, dynamic> _$LocalizedTextToJson(LocalizedText instance) => <String, dynamic>{
  'ja': instance.ja,
  'en': instance.en,
};
