import 'dart:typed_data';
import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Stateless access boundary for the logistics business flow.
abstract interface class LogisticsRepository {
  /// Masters.
  Future<LogisticsMasters> masters();

  /// Candidates.
  Future<List<LogisticsCandidate>> candidates(
    LogisticsWorkflow workflow, {
    int? partnerId,
    int? officeId,
    int? destinationId,
  });

  /// Work order.
  Future<LogisticsWorkOrder> workOrder(
    LogisticsCandidate candidate,
    String operationKey, {

    /// Container sorting.
    bool containerSorting = false,
    int? upstreamWorkOrderId,
  });

  /// Upstream orders.
  Future<List<LogisticsWorkOrder>> upstreamOrders(int itemVariantId);

  /// Create lot.
  Future<LogisticsMaster> createLot(String operationKey);

  /// Selects csv file for the current operation.
  Future<LogisticsCsvFile?> selectCsvFile();

  /// Change reservation.
  Future<void> changeReservation(LogisticsReservation reservation, num quantity, String operationKey);

  /// Execute work.
  Future<void> executeWork(LogisticsWorkCommand command, String operationKey);

  /// Stocks.
  Future<List<LogisticsStock>> stocks(int ownerOrgId);

  /// Reservations.
  Future<List<LogisticsReservation>> reservations();

  /// Reserve.
  Future<void> reserve(int stockId, int detailId, num quantity, String operationKey);

  /// Release reservation.
  Future<void> releaseReservation(LogisticsReservation reservation, String operationKey);

  /// Counts.
  Future<List<LogisticsCount>> counts();

  /// Start count.
  Future<LogisticsCount> startCount(int stockId, String operationKey);

  /// Record count.
  Future<LogisticsCount> recordCount(LogisticsCount count, num quantity, String operationKey);

  /// Approve count.
  Future<void> approveCount(LogisticsCount count, String operationKey);

  /// Csv settings.
  Future<List<LogisticsCsvSetting>> csvSettings(int orgId, int? officeId);

  /// Save csv setting.
  Future<LogisticsCsvSetting> saveCsvSetting(LogisticsCsvSetting setting, String operationKey);

  /// Import csv.
  Future<LogisticsImportJob> importCsv(
    LogisticsCsvSetting setting,
    String voucherType,
    String fileName,
    Uint8List bytes,
    String createKey,
    String uploadKey,
    LogisticsCsvEncoding encoding,
  );

  /// Import status.
  Future<LogisticsImportJob> importStatus(int id);

  /// Print label.
  Future<void> printLabel({
    required String partner,
    required String item,
    required String destination,
    required int copies,
  });
}
