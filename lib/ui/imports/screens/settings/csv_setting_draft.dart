import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'csv_setting_draft.freezed.dart';

/// Unsaved column input, including temporarily invalid numeric text.
@freezed
abstract class CsvColumnDraft with _$CsvColumnDraft {
  /// Creates one semantic field input.
  const factory CsvColumnDraft({required LogisticsCsvField field, required String rawNumber}) = _CsvColumnDraft;
}

/// Unsaved mappings for one voucher type; all types share one draft owner.
@freezed
abstract class CsvTypeDraft with _$CsvTypeDraft {
  /// Creates a type-specific mapping draft.
  const factory CsvTypeDraft({required String voucherType, required List<CsvColumnDraft> columns}) = _CsvTypeDraft;
}
