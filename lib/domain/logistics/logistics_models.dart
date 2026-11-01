import 'package:freezed_annotation/freezed_annotation.dart';

part 'logistics_models.freezed.dart';

/// Stable menu identities supplied by the login-session snapshot.
enum LogisticsWorkflow {
  /// Arrival confirmation.
  receiving,

  /// Storage placement.
  putaway,

  /// Storage retrieval.
  picking,

  /// Label preparation and printing.
  labeling,

  /// Delivery sorting.
  sorting,

  /// Shipment confirmation.
  shipping,

  /// Stock, reservations and inventory counts.
  stock,

  /// CSV mappings and imports.
  imports,
}

/// Typed logistics master.
@freezed
abstract class LogisticsMaster with _$LogisticsMaster {
  /// Creates the logistics master value.
  const factory LogisticsMaster({required int id, required String label, int? orgId}) = _LogisticsMaster;
}

/// Typed logistics masters.
@freezed
abstract class LogisticsMasters with _$LogisticsMasters {
  /// Creates the logistics masters value.
  const factory LogisticsMasters({
    @Default([]) List<LogisticsMaster> organizations,
    @Default([]) List<LogisticsMaster> offices,
    @Default([]) List<LogisticsMaster> items,
    @Default([]) List<LogisticsMaster> locations,
    @Default([]) List<LogisticsMaster> lots,
    @Default([]) List<LogisticsMaster> stockStatuses,
  }) = _LogisticsMasters;
}

/// Typed logistics candidate.
@freezed
abstract class LogisticsCandidate with _$LogisticsCandidate {
  /// Creates the logistics candidate value.
  const factory LogisticsCandidate({
    required int id,
    required int voucherId,
    required String voucherNumber,
    required int itemVariantId,
    required String itemLabel,
    required num quantity,
    int? workOrderId,
    int? deliveryToOfficeId,
    int? deliveryFromOfficeId,
    @Default('') String voucherType,
    @Default('') String stockType,
  }) = _LogisticsCandidate;
  const LogisticsCandidate._();

  /// Plain quantity text used to initialize a whole-unit input.
  String get quantityText => quantity.round().toString();
}

/// Typed logistics work step.
@freezed
abstract class LogisticsWorkStep with _$LogisticsWorkStep {
  /// Creates the logistics work step value.
  const factory LogisticsWorkStep({required String kind, required num completedQuantity}) = _LogisticsWorkStep;
}

/// Typed logistics work order.
@freezed
abstract class LogisticsWorkOrder with _$LogisticsWorkOrder {
  /// Creates the logistics work order value.
  const factory LogisticsWorkOrder({
    required int id,
    required num quantity,
    required int version,
    @Default([]) List<LogisticsWorkStep> steps,
  }) = _LogisticsWorkOrder;
}

/// Typed logistics stock.
@freezed
abstract class LogisticsStock with _$LogisticsStock {
  /// Creates the logistics stock value.
  const factory LogisticsStock({
    required int id,
    required int ownerOrgId,
    required int itemVariantId,
    required int locationId,
    required int lotId,
    required int stockStatusId,
    required num quantity,
    required num reservedQuantity,
    required num availableQuantity,
  }) = _LogisticsStock;
}

/// Current stock allocation belonging to the same logical reservation.
@freezed
abstract class LogisticsReservationAllocation with _$LogisticsReservationAllocation {
  /// Creates the immutable allocation snapshot.
  const factory LogisticsReservationAllocation({required int stockBalanceId, required num quantity}) =
      _LogisticsReservationAllocation;
}

/// Typed logistics reservation.
@freezed
abstract class LogisticsReservation with _$LogisticsReservation {
  /// Creates the logistics reservation value.
  const factory LogisticsReservation({
    required int id,
    required int stockBalanceId,
    required int voucherDetailId,
    required num quantity,
    required num consumedQuantity,
    required bool released,
    required int version,
    @Default([]) List<LogisticsReservationAllocation> allocations,
  }) = _LogisticsReservation;
}

/// Named snapshot of stock and reservations used to select an allocation.
@freezed
abstract class LogisticsAllocations with _$LogisticsAllocations {
  /// Creates a typed Repository result with read-only collections.
  const factory LogisticsAllocations({
    required List<LogisticsStock> stocks,
    required List<LogisticsReservation> reservations,
  }) = _LogisticsAllocations;
}

/// Typed logistics count.
@freezed
abstract class LogisticsCount with _$LogisticsCount {
  /// Creates the logistics count value.
  const factory LogisticsCount({
    required int id,
    required int stockBalanceId,
    required num baselineQuantity,
    required int version,
    num? countedQuantity,
    String? approvedAt,
  }) = _LogisticsCount;
}

/// Typed logistics csv column.
@freezed
abstract class LogisticsCsvColumn with _$LogisticsCsvColumn {
  /// Creates the logistics csv column value.
  const factory LogisticsCsvColumn({required int number, required String field}) = _LogisticsCsvColumn;
}

/// Typed logistics csv mapping.
@freezed
abstract class LogisticsCsvMapping with _$LogisticsCsvMapping {
  /// Creates the logistics csv mapping value.
  const factory LogisticsCsvMapping({required String voucherType, required List<LogisticsCsvColumn> columns}) =
      _LogisticsCsvMapping;
}

/// Typed logistics csv setting.
@freezed
abstract class LogisticsCsvSetting with _$LogisticsCsvSetting {
  /// Creates the logistics csv setting value.
  const factory LogisticsCsvSetting({
    required int orgId,
    required String code,
    required String name,
    required int skipRecords,
    required List<LogisticsCsvMapping> mappings,
    int? id,
    int? officeId,
    @Default(1) int version,
  }) = _LogisticsCsvSetting;
}

/// Typed logistics import job.
@freezed
abstract class LogisticsImportJob with _$LogisticsImportJob {
  /// Creates the logistics import job value.
  const factory LogisticsImportJob({
    required int id,
    required String state,
    String? failureCode,
    @Default(0) int processedRecordCount,
  }) = _LogisticsImportJob;
}

/// Typed logistics csv file.
@freezed
abstract class LogisticsCsvFile with _$LogisticsCsvFile {
  /// Creates the logistics csv file value.
  const factory LogisticsCsvFile({required String name, required List<int> bytes}) = _LogisticsCsvFile;
}

/// Typed logistics work command.
@freezed
abstract class LogisticsWorkCommand with _$LogisticsWorkCommand {
  /// Creates the logistics work command value.
  const factory LogisticsWorkCommand({
    required int workOrderId,
    required String kind,
    required num quantity,
    required int ownerOrgId,
    required int lotId,
    required int stockStatusId,
    int? sourceLocationId,
    int? destinationLocationId,
    int? deliveryToOfficeId,
    String? containerCode,
    int? reservationId,
  }) = _LogisticsWorkCommand;
}

/// Whether a failed update can be proven not to have committed.
enum LogisticsFailureOutcome {
  /// The operation was rejected before any business update was committed.
  notApplied,

  /// The response cannot establish whether the update was committed.
  unknown,
}

/// Typed operation failure, including whether starting a new update is safe.
final class LogisticsFailure implements Exception {
  /// Creates the logistics failure value.
  const LogisticsFailure(this.code, {this.retryable = false, this.outcome = LogisticsFailureOutcome.unknown});

  /// Code.
  final String code;

  /// Retryable.
  final bool retryable;

  /// Application status is independent of transport retry eligibility.
  final LogisticsFailureOutcome outcome;
}

/// Supported semantic CSV fields; wire keys remain at the adapter boundary.
enum LogisticsCsvField {
  /// CSV voucher number.
  voucherNumber('transaction.voucherNumber'),

  /// CSV planned shipment date.
  plannedShipmentDate('voucher.plannedShipmentDate'),

  /// CSV planned receipt date.
  plannedReceiptDate('voucher.plannedReceiptDate'),

  /// CSV planned work date.
  plannedWorkDate('voucher.plannedWorkDate'),

  /// CSV delivery from office.
  deliveryFromOffice('voucher.deliveryFromOfficeId'),

  /// CSV delivery to office.
  deliveryToOffice('voucher.deliveryToOfficeId'),

  /// CSV final delivery office.
  finalDeliveryOffice('voucher.finalDeliveryToOfficeId'),

  /// CSV remarks.
  remarks('voucher.remarks'),

  /// CSV item variant.
  itemVariant('detail.itemVariantId'),

  /// CSV package quantity.
  packageQuantity('detail.packageQuantity'),

  /// CSV loose quantity.
  looseQuantity('detail.looseQuantity'),

  /// CSV units per package.
  unitsPerPackage('detail.unitsPerPackage'),

  /// CSV unit weight.
  unitWeight('detail.unitWeight'),

  /// CSV transaction line number.
  transactionLineNumber('detail.transactionLineNumber'),

  /// CSV stock type.
  stockType('detail.logisticsStockTypeCode'),

  /// CSV transaction import key.
  transactionImportKey('transaction.importKey'),

  /// CSV voucher import key.
  voucherImportKey('voucher.importKey'),

  /// CSV detail import key.
  detailImportKey('detail.importKey');

  /// Creates the logistics csv field value.
  const LogisticsCsvField(this.wireKey);

  /// Wire key.
  final String wireKey;
}

/// Encoding declared for the selected CSV file.
enum LogisticsCsvEncoding {
  /// Unicode UTF-8 bytes.
  utf8,

  /// Japanese Shift JIS bytes.
  shiftJis,
}
