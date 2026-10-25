import 'dart:typed_data';

import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/imports/imports_repository.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/infrastructure/logistics/logistics_api_gateway.dart';

/// Maps the imports boundary to the stateless API gateway.
final class ApiImportsRepository implements ImportsRepository {
  /// Creates the api imports repository value.
  const ApiImportsRepository(this._gateway);
  final LogisticsApiGateway _gateway;
  @override
  Future<LogisticsMasters> masters() => _gateway.masters();
  @override
  Future<List<LogisticsCsvSetting>> csvSettings(int orgId, int? officeId) => _gateway.csvSettings(orgId, officeId);
  @override
  Future<LogisticsCsvSetting> saveCsvSetting(LogisticsCsvSetting setting, String operationKey) =>
      _gateway.saveCsvSetting(setting, operationKey);
  @override
  Future<LogisticsCsvFile?> selectCsvFile() => _gateway.selectCsvFile();
  @override
  Future<LogisticsImportJob> importCsv(
    LogisticsCsvSetting setting,
    String voucherType,
    String fileName,
    Uint8List bytes,
    String createKey,
    String uploadKey,
    LogisticsCsvEncoding encoding, {
    OperationCancellation? cancellation,
  }) => _gateway.importCsv(
    setting,
    voucherType,
    fileName,
    bytes,
    createKey,
    uploadKey,
    encoding,
    cancellation: cancellation,
  );
  @override
  Future<LogisticsImportJob> importStatus(int id, {OperationCancellation? cancellation}) =>
      _gateway.importStatus(id, cancellation: cancellation);
}
