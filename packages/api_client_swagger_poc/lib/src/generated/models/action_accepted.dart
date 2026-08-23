// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'action_accepted_state.dart';

part 'action_accepted.freezed.dart';
part 'action_accepted.g.dart';

@Freezed()
abstract class ActionAccepted with _$ActionAccepted {
  const factory ActionAccepted({
    required String operationId,
    required String clientOperationId,
    required ActionAcceptedState state,
    required DateTime acceptedAt,
  }) = _ActionAccepted;

  factory ActionAccepted.fromJson(Map<String, Object?> json) =>
      _$ActionAcceptedFromJson(json);
}
