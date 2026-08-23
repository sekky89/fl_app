// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'localized_text.freezed.dart';
part 'localized_text.g.dart';

@Freezed()
abstract class LocalizedText with _$LocalizedText {
  const factory LocalizedText({
    required String ja,
    required String en,
  }) = _LocalizedText;
  
  factory LocalizedText.fromJson(Map<String, Object?> json) => _$LocalizedTextFromJson(json);
}
