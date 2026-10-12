// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'logistics_named_reference.freezed.dart';
part 'logistics_named_reference.g.dart';

@Freezed()
abstract class LogisticsNamedReference with _$LogisticsNamedReference {
  const factory LogisticsNamedReference({required int id, required String? name}) = _LogisticsNamedReference;

  factory LogisticsNamedReference.fromJson(Map<String, Object?> json) => _$LogisticsNamedReferenceFromJson(json);
}
