// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'csv_import_setting_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CsvImportSettingPage _$CsvImportSettingPageFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['items', 'nextAfterId'],
    requiredKeys: const ['items', 'nextAfterId'],
    disallowNullValues: const ['items'],
  );
  return CsvImportSettingPage(
    items: (json['items'] as List<dynamic>)
        .map((e) => CsvImportSettingSummary.fromJson(e as Map<String, dynamic>))
        .toList(),
    nextAfterId: CsvImportSettingPage._read_nextAfterId(json['nextAfterId']),
  );
}

Map<String, dynamic> _$CsvImportSettingPageToJson(CsvImportSettingPage instance) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextAfterId': CsvImportSettingPage._write_nextAfterId(instance.nextAfterId),
};
