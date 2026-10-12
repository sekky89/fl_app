import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/logistics/flow/contracts/logistics_screen_contracts.dart';
import 'package:fl_app/ui/logistics/flow/logistics_flow_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'logistics_screen_flow_adapters.g.dart';

/// Logistics hub data.
@riverpod
LogisticsHubData logisticsHubData(Ref ref) => ref.watch(logisticsFlowStoreProvider);

/// Logistics work data.
@riverpod
LogisticsWorkData logisticsWorkData(Ref ref) => ref.watch(logisticsFlowStoreProvider);

/// Logistics hub flow.
@riverpod
LogisticsHubFlowContract logisticsHubFlow(Ref ref) => _HubPort(ref);

/// Logistics work flow.
@riverpod
LogisticsWorkFlowContract logisticsWorkFlow(Ref ref) => _WorkPort(ref);

class _HubPort implements LogisticsHubFlowContract {
  const _HubPort(this.ref);
  final Ref ref;
  LogisticsFlowStore get _flow => ref.read(logisticsFlowStoreProvider.notifier);

  /// Retry load.
  @override
  Future<void> retryLoad() => _flow.retryLoad();

  /// Choose candidate.
  @override
  Future<bool> chooseCandidate(LogisticsCandidate candidate) => _flow.chooseCandidate(candidate);
  @override
  void setPartner(int? value) => _flow.setPartner(value);
  @override
  void setOffice(int? value) => _flow.setOffice(value);
  @override
  void setDestination(int? value) => _flow.setDestination(value);
  @override
  void setOwner(int? value) => _flow.setOwner(value);
  @override
  void setSorting({required bool value}) => _flow.setSorting(value: value);
  @override
  void setQuantity(String value) => _flow.setQuantity(value);

  /// Loads  candidates from the current authenticated scope.
  @override
  Future<void> loadCandidates() => _flow.loadCandidates();

  /// Refresh stock.
  @override
  Future<void> refreshStock() => _flow.refreshStock();
  @override
  void selectStock(LogisticsStock value) => _flow.selectStock(value);

  /// Reservation candidates.
  @override
  Future<void> reservationCandidates() => _flow.reservationCandidates();
  @override
  void selectReservationTarget(LogisticsCandidate value) => _flow.selectReservationTarget(value);

  /// Reserve.
  @override
  Future<void> reserve() => _flow.reserve();

  /// Release.
  @override
  Future<void> release(LogisticsReservation value) => _flow.release(value);
  @override
  void selectReservation(LogisticsReservation value) => _flow.selectReservation(value);

  /// Change reservation.
  @override
  Future<void> changeReservation() => _flow.changeReservation();

  /// Start count.
  @override
  Future<void> startCount() => _flow.startCount();
  @override
  void selectCount(LogisticsCount value) => _flow.selectCount(value);

  /// Record count.
  @override
  Future<void> recordCount() => _flow.recordCount();

  /// Approve count.
  @override
  Future<void> approveCount() => _flow.approveCount();

  /// Loads  settings from the current authenticated scope.
  @override
  Future<void> loadSettings() => _flow.loadSettings();
  @override
  void editSetting(LogisticsCsvSetting? value) => _flow.editSetting(value);
  @override
  void setSettingCode(String value) => _flow.setSettingCode(value);
  @override
  void setSettingName(String value) => _flow.setSettingName(value);
  @override
  void setSkipRecords(String value) => _flow.setSkipRecords(value);
  @override
  void setMappingColumn(LogisticsCsvField field, String column) => _flow.setMappingColumn(field, column);
  @override
  void setVoucherType(String value) => _flow.setVoucherType(value);
  @override
  void setFileName(String value) => _flow.setFileName(value);
  @override
  void setCsv(String value) => _flow.setCsv(value);

  /// Save setting.
  @override
  Future<void> saveSetting() => _flow.saveSetting();

  /// Selects file for the current operation.
  @override
  Future<void> selectFile() => _flow.selectFile();
  @override
  void setEncoding(LogisticsCsvEncoding value) => _flow.setEncoding(value);

  /// Import csv.
  @override
  Future<void> importCsv() => _flow.importCsv();

  /// Refresh import.
  @override
  Future<void> refreshImport() => _flow.refreshImport();
}

class _WorkPort implements LogisticsWorkFlowContract {
  const _WorkPort(this.ref);
  @override
  void selectWorkReservation(int? value) => _flow.selectWorkReservation(value);
  @override
  Future<void> loadWorkReservations() => _flow.loadWorkReservations();
  final Ref ref;
  LogisticsFlowStore get _flow => ref.read(logisticsFlowStoreProvider.notifier);
  @override
  void selectUpstream(int? value) => _flow.selectUpstream(value);
  @override
  void setDestination(int? value) => _flow.setWorkDestination(value);
  @override
  void setCopies(String value) => _flow.setCopies(value);
  @override
  void setQuantity(String value) => _flow.setQuantity(value);
  @override
  void setOwner(int? value) => _flow.setOwner(value);
  @override
  void setLot(int? value) => _flow.setLot(value);
  @override
  void setStockStatus(int? value) => _flow.setStockStatus(value);
  @override
  void setSource(int? value) => _flow.setSource(value);
  @override
  void setTarget(int? value) => _flow.setTarget(value);
  @override
  void setContainer(String value) => _flow.setContainer(value);

  /// Begin work.
  @override
  Future<void> beginWork() => _flow.beginWork();
  @override
  Future<void> refreshWorkOrder() => _flow.refreshWorkOrder();

  /// Create lot.
  @override
  Future<void> createLot() => _flow.createLot();

  /// Print label.
  @override
  Future<void> printLabel() => _flow.printLabel();

  /// Submit work.
  @override
  Future<void> submitWork() => _flow.submitWork();
}
