// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'csv_type_mapping.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CsvTypeMapping _$CsvTypeMappingFromJson(Map<String, dynamic> json) => _CsvTypeMapping(
  voucherType: json['voucherType'] as String,
  columns: (json['columns'] as List<dynamic>).map((e) => CsvColumnMapping.fromJson(e as Map<String, dynamic>)).toList(),
);

Map<String, dynamic> _$CsvTypeMappingToJson(_CsvTypeMapping instance) => <String, dynamic>{
  'voucherType': instance.voucherType,
  'columns': instance.columns,
};
