// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'csv_type_mapping.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CsvTypeMapping _$CsvTypeMappingFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['voucherType', 'columns'],
    requiredKeys: const ['voucherType', 'columns'],
    disallowNullValues: const ['voucherType', 'columns'],
  );
  return CsvTypeMapping(
    voucherType: json['voucherType'] as String,
    columns: (json['columns'] as List<dynamic>)
        .map((e) => CsvColumnMapping.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

Map<String, dynamic> _$CsvTypeMappingToJson(CsvTypeMapping instance) => <String, dynamic>{
  'voucherType': instance.voucherType,
  'columns': instance.columns.map((e) => e.toJson()).toList(),
};
