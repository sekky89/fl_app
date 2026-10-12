import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Observable loading and outcome feedback shared by logistics screens.
abstract interface class LogisticsFeedbackData {
  /// Busy.
  bool get busy;

  /// Error.
  String? get error;

  /// Notice.
  String? get notice;
}

/// Read-only hub data. A view never receives the concrete state owner.
abstract interface class LogisticsHubData implements LogisticsFeedbackData {
  /// Workflow.
  LogisticsWorkflow? get workflow;

  /// Masters.
  LogisticsMasters? get masters;

  /// Busy.
  @override
  bool get busy;

  /// Error.
  @override
  String? get error;

  /// Notice.
  @override
  String? get notice;

  /// Partner id.
  int? get partnerId;

  /// Office id.
  int? get officeId;

  /// Destination id.
  int? get destinationId;

  /// Owner org id.
  int? get ownerOrgId;

  /// Container sorting.
  bool get containerSorting;

  /// Candidates.
  List<LogisticsCandidate> get candidates;

  /// Candidate.
  LogisticsCandidate? get candidate;

  /// Stocks.
  List<LogisticsStock> get stocks;

  /// Reservations.
  List<LogisticsReservation> get reservations;

  /// Counts.
  List<LogisticsCount> get counts;

  /// Selects d stock for the current operation.
  LogisticsStock? get selectedStock;

  /// Selects d count for the current operation.
  LogisticsCount? get selectedCount;

  /// Selects d reservation for the current operation.
  LogisticsReservation? get selectedReservation;

  /// Quantity.
  String get quantity;

  /// Updates ings in the active flow.
  List<LogisticsCsvSetting> get settings;

  /// Updates ing in the active flow.
  LogisticsCsvSetting? get setting;

  /// Updates ing code in the active flow.
  String get settingCode;

  /// Updates ing name in the active flow.
  String get settingName;

  /// Skip records.
  String get skipRecords;

  /// Mapping text.
  String get mappingText;

  /// Voucher type.
  String get voucherType;

  /// File name.
  String get fileName;

  /// Csv text.
  String get csvText;

  /// Csv file.
  LogisticsCsvFile? get csvFile;

  /// Declared encoding for the selected CSV bytes.
  LogisticsCsvEncoding get csvEncoding;

  /// Import job.
  LogisticsImportJob? get importJob;
}

/// Read-only execution data supplied by the active flow.
abstract interface class LogisticsWorkData implements LogisticsFeedbackData {
  /// Workflow.
  LogisticsWorkflow? get workflow;

  /// Masters.
  LogisticsMasters? get masters;

  /// Busy.
  @override
  bool get busy;

  /// Error.
  @override
  String? get error;

  /// Notice.
  @override
  String? get notice;

  /// Candidate.
  LogisticsCandidate? get candidate;

  /// Order.
  LogisticsWorkOrder? get order;

  /// Upstream orders.
  List<LogisticsWorkOrder> get upstreamOrders;

  /// Upstream order id.
  int? get upstreamOrderId;

  /// Reservation identity retained across outbound work.
  int? get workReservationId;

  /// Stock rows used to validate the selectable reservation allocation.
  List<LogisticsStock> get stocks;

  /// Candidate reservation snapshots loaded for outbound execution.
  List<LogisticsReservation> get reservations;

  /// Destination id.
  int? get destinationId;

  /// Partner id.
  int? get partnerId;

  /// Owner org id.
  int? get ownerOrgId;

  /// Lot id.
  int? get lotId;

  /// Stock status id.
  int? get stockStatusId;

  /// Source location id.
  int? get sourceLocationId;

  /// Destination location id.
  int? get destinationLocationId;

  /// Quantity.
  String get quantity;

  /// Container code.
  String get containerCode;

  /// Container sorting.
  bool get containerSorting;

  /// Copies.
  String get copies;
}

/// Only operations used by the list, stock and import hub.
abstract interface class LogisticsHubFlowContract {
  /// Retry load.
  Future<void> retryLoad();

  /// Choose candidate.
  Future<bool> chooseCandidate(LogisticsCandidate candidate);

  /// Updates partner in the current flow.
  void setPartner(int? value);

  /// Updates office in the current flow.
  void setOffice(int? value);

  /// Updates destination in the current flow.
  void setDestination(int? value);

  /// Updates owner in the current flow.
  void setOwner(int? value);

  /// Updates sorting in the current flow.
  void setSorting({required bool value});

  /// Updates quantity in the current flow.
  void setQuantity(String value);

  /// Loads  candidates from the current authenticated scope.
  Future<void> loadCandidates();

  /// Refresh stock.
  Future<void> refreshStock();

  /// Select stock.
  void selectStock(LogisticsStock value);

  /// Reservation candidates.
  Future<void> reservationCandidates();

  /// Select reservation target.
  void selectReservationTarget(LogisticsCandidate value);

  /// Reserve.
  Future<void> reserve();

  /// Release.
  Future<void> release(LogisticsReservation value);

  /// Select reservation.
  void selectReservation(LogisticsReservation value);

  /// Change reservation.
  Future<void> changeReservation();

  /// Start count.
  Future<void> startCount();

  /// Select count.
  void selectCount(LogisticsCount value);

  /// Record count.
  Future<void> recordCount();

  /// Approve count.
  Future<void> approveCount();

  /// Loads  settings from the current authenticated scope.
  Future<void> loadSettings();

  /// Edit setting.
  void editSetting(LogisticsCsvSetting? value);

  /// Updates setting code in the current flow.
  void setSettingCode(String value);

  /// Updates setting name in the current flow.
  void setSettingName(String value);

  /// Updates skip records in the current flow.
  void setSkipRecords(String value);

  /// Updates mapping column in the current flow.
  void setMappingColumn(LogisticsCsvField field, String column);

  /// Updates voucher type in the current flow.
  void setVoucherType(String value);

  /// Updates file name in the current flow.
  void setFileName(String value);

  /// Updates csv in the current flow.
  void setCsv(String value);

  /// Save setting.
  Future<void> saveSetting();

  /// Selects file for the current operation.
  Future<void> selectFile();

  /// Selects the file encoding without changing its bytes.
  void setEncoding(LogisticsCsvEncoding value);

  /// Import csv.
  Future<void> importCsv();

  /// Refresh import.
  Future<void> refreshImport();
}

/// Typed logistics work flow contract.
abstract interface class LogisticsWorkFlowContract {
  /// Selects one matching logical reservation.
  void selectWorkReservation(int? value);

  /// Reads current matching reservation allocations.
  Future<void> loadWorkReservations();

  /// Select upstream.
  void selectUpstream(int? value);

  /// Updates destination in the current flow.
  void setDestination(int? value);

  /// Updates copies in the current flow.
  void setCopies(String value);

  /// Updates quantity in the current flow.
  void setQuantity(String value);

  /// Updates owner in the current flow.
  void setOwner(int? value);

  /// Updates lot in the current flow.
  void setLot(int? value);

  /// Updates stock status in the current flow.
  void setStockStatus(int? value);

  /// Updates source in the current flow.
  void setSource(int? value);

  /// Updates target in the current flow.
  void setTarget(int? value);

  /// Updates container in the current flow.
  void setContainer(String value);

  /// Begin work.
  Future<void> beginWork();

  /// Reloads persisted work progress without replaying a result.
  Future<void> refreshWorkOrder();

  /// Create lot.
  Future<void> createLot();

  /// Print label.
  Future<void> printLabel();

  /// Submit work.
  Future<void> submitWork();
}
