// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'lot_record.freezed.dart';
part 'lot_record.g.dart';

/// Initial design for t_lots; remaining attributes, associations and HTTP operations are deferred.
@Freezed()
abstract class LotRecord with _$LotRecord {
  const factory LotRecord({required String? name, required int id}) = _LotRecord;

  factory LotRecord.fromJson(Map<String, Object?> json) => _$LotRecordFromJson(json);
}
