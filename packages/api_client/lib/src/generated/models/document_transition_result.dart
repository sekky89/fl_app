// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'document_transition_result_status.dart';

part 'document_transition_result.freezed.dart';
part 'document_transition_result.g.dart';

@Freezed()
abstract class DocumentTransitionResult with _$DocumentTransitionResult {
  const factory DocumentTransitionResult({
    required String documentId,
    required DocumentTransitionResultStatus status,
  }) = _DocumentTransitionResult;
  
  factory DocumentTransitionResult.fromJson(Map<String, Object?> json) => _$DocumentTransitionResultFromJson(json);
}
