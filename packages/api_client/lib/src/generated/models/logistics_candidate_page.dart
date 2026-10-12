// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'logistics_candidate.dart';

part 'logistics_candidate_page.freezed.dart';
part 'logistics_candidate_page.g.dart';

@Freezed()
abstract class LogisticsCandidatePage with _$LogisticsCandidatePage {
  const factory LogisticsCandidatePage({required List<LogisticsCandidate> items, required int? nextAfterId}) =
      _LogisticsCandidatePage;

  factory LogisticsCandidatePage.fromJson(Map<String, Object?> json) => _$LogisticsCandidatePageFromJson(json);
}
