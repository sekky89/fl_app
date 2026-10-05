// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'lot.freezed.dart';
part 'lot.g.dart';

@Freezed()
abstract class Lot with _$Lot {
  const factory Lot({
    required String lotId,
    required String productFamilyId,
    required String code,
    required DateTime? expiresOn,
    required bool active,
  }) = _Lot;
  
  factory Lot.fromJson(Map<String, Object?> json) => _$LotFromJson(json);
}
