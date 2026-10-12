// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'logistics_organization.freezed.dart';
part 'logistics_organization.g.dart';

@Freezed()
abstract class LogisticsOrganization with _$LogisticsOrganization {
  const factory LogisticsOrganization({required int id, required String code, required String name}) =
      _LogisticsOrganization;

  factory LogisticsOrganization.fromJson(Map<String, Object?> json) => _$LogisticsOrganizationFromJson(json);
}
