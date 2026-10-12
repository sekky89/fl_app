// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'logistics_office.freezed.dart';
part 'logistics_office.g.dart';

@Freezed()
abstract class LogisticsOffice with _$LogisticsOffice {
  const factory LogisticsOffice({required int id, required int orgId, required String code, required String name}) =
      _LogisticsOffice;

  factory LogisticsOffice.fromJson(Map<String, Object?> json) => _$LogisticsOfficeFromJson(json);
}
