// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'csv_import_setting_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CsvImportSettingPage _$CsvImportSettingPageFromJson(Map<String, dynamic> json) => _CsvImportSettingPage(
  items: (json['items'] as List<dynamic>)
      .map((e) => CsvImportSettingSummary.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextAfterId: (json['nextAfterId'] as num?)?.toInt(),
);

Map<String, dynamic> _$CsvImportSettingPageToJson(_CsvImportSettingPage instance) => <String, dynamic>{
  'items': instance.items,
  'nextAfterId': instance.nextAfterId,
};
