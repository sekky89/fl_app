import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Data visible only to the overview screen.
abstract interface class StockOverviewData {
  /// busy.
  bool get busy;

  /// error.
  String? get error;

  /// notice.
  String? get notice;

  /// masters.
  LogisticsMasters? get masters;

  /// ownerOrgId.
  int? get ownerOrgId;

  /// stocks.
  List<LogisticsStock> get stocks;
}

/// Actions supported by the overview screen.
abstract interface class StockOverviewFlow {
  /// Resolves a declared route from the immutable session snapshot.
  String? routeForStage(StockStage stage);

  /// setOwner.
  void setOwner(int? value);

  /// refreshStock.
  Future<void> refreshStock();

  /// selectStock.
  void selectStock(LogisticsStock value);

  /// retryLoad.
  Future<void> retryLoad();
}

/// Data visible only to the edit screen.
abstract interface class StockEditData {
  /// busy.
  bool get busy;

  /// error.
  String? get error;

  /// notice.
  String? get notice;


  /// selectedStock.
  LogisticsStock? get selectedStock;

  /// candidate.
  LogisticsCandidate? get candidate;

  /// candidates.
  List<LogisticsCandidate> get candidates;
}

/// Actions supported by the edit screen.
abstract interface class StockEditFlow {
  /// Resolves a declared route from the immutable session snapshot.
  String? routeForStage(StockStage stage);

  /// reservationCandidates.
  Future<void> reservationCandidates();

  /// selectReservationTarget.
  void selectReservationTarget(LogisticsCandidate value);

  /// reserve.
  Future<void> reserve(num quantity);

  /// startCount.
  Future<bool> startCount();
}

/// Data visible only to the reservations screen.
abstract interface class StockReservationsData {
  /// busy.
  bool get busy;

  /// error.
  String? get error;

  /// notice.
  String? get notice;

  /// reservations.
  List<LogisticsReservation> get reservations;

  /// selectedReservation.
  LogisticsReservation? get selectedReservation;
}

/// Actions supported by the reservations screen.
abstract interface class StockReservationsFlow {
  /// Resolves a declared route from the immutable session snapshot.
  String? routeForStage(StockStage stage);

  /// selectReservation.
  void selectReservation(LogisticsReservation value);

  /// changeReservation.
  Future<void> changeReservation(num quantity);

  /// release.
  Future<void> release(LogisticsReservation value);

  /// refreshStock.
  Future<void> refreshStock();
}

/// Data visible only to the counts screen.
abstract interface class StockCountsData {
  /// busy.
  bool get busy;

  /// error.
  String? get error;

  /// notice.
  String? get notice;

  /// counts.
  List<LogisticsCount> get counts;

  /// selectedCount.
  LogisticsCount? get selectedCount;
}

/// Actions supported by the counts screen.
abstract interface class StockCountsFlow {
  /// Resolves a declared route from the immutable session snapshot.
  String? routeForStage(StockStage stage);

  /// selectCount.
  void selectCount(LogisticsCount value);

  /// recordCount.
  Future<void> recordCount(num quantity);

  /// approveCount.
  Future<void> approveCount(num savedQuantity);

  /// refreshStock.
  Future<void> refreshStock();
}

/// Typed stages declared by the immutable session workflow.
enum StockStage {
  /// The overview screen stage.
  overview,

  /// The edit screen stage.
  edit,

  /// The reservations screen stage.
  reservations,

  /// The counts screen stage.
  counts,
}
