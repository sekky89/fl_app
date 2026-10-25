import 'dart:typed_data';
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Stateless data access for the imports flow.
abstract interface class ImportsRepository {
  /// masters.
  Future<LogisticsMasters> masters();

  /// csvSettings.
  Future<List<LogisticsCsvSetting>> csvSettings(int orgId, int? officeId);

  /// saveCsvSetting.
  Future<LogisticsCsvSetting> saveCsvSetting(LogisticsCsvSetting setting, String operationKey);

  /// selectCsvFile.
  Future<LogisticsCsvFile?> selectCsvFile();

  /// importCsv.
  Future<LogisticsImportJob> importCsv(
    LogisticsCsvSetting setting,
    String voucherType,
    String fileName,
    Uint8List bytes,
    String createKey,
    String uploadKey,
    LogisticsCsvEncoding encoding, {
    OperationCancellation? cancellation,
  });

  /// importStatus.
  Future<LogisticsImportJob> importStatus(int id, {OperationCancellation? cancellation});
}
