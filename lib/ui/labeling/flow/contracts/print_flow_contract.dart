import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Minimal business snapshot needed by the labeling print screen.
abstract interface class LabelingPrintData {
  /// Read-only busy for this stage.
  bool get busy;

  /// Read-only error for this stage.
  String? get error;

  /// Read-only resultSaved for this stage.
  bool get resultSaved;

  /// Read-only candidate for this stage.
  LogisticsCandidate? get candidate;

  /// Read-only order for this stage.
  LogisticsWorkOrder? get order;

  /// Read-only organizations for this stage.
  List<LogisticsMaster> get organizations;

  /// Read-only lots for this stage.
  List<LogisticsMaster> get lots;

  /// Read-only statuses for this stage.
  List<LogisticsMaster> get statuses;

  /// Read-only locations for this stage.
  List<LogisticsMaster> get locations;

  /// Read-only destinations for this stage.
  List<LogisticsMaster> get destinations;
}

/// Only operations callable by the labeling print ViewModel.
abstract interface class LabelingPrintFlowContract {
  /// Reload within this stage contract.
  Future<bool> reload();

  /// Prepare within this stage contract.
  Future<bool> prepare();

  /// Refresh within this stage contract.
  Future<bool> refresh();

  /// Createlot within this stage contract.
  Future<int?> createLot();

  /// Submit within this stage contract.
  Future<bool> submit({required int quantity, required int ownerOrgId, required int lotId, required int stockStatusId});

  /// Print within this stage contract.
  Future<bool> print({required int destinationOfficeId, required int copies});
}
