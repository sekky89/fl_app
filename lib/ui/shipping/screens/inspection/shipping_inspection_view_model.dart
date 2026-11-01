import 'dart:async';

import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/app/composition/shipping/shipping_providers.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/shipping/shipping_repository.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shipping_inspection_view_model.freezed.dart';
part 'shipping_inspection_view_model.g.dart';

/// Inputs and navigation effects scoped to the shipping inspection screen.
@freezed
abstract class ShippingInspectionInput with _$ShippingInspectionInput {
  /// Identifiers and small conditions decoded at the route boundary.
  const factory ShippingInspectionInput({required int partnerId, required int destinationOfficeId}) =
      _ShippingInspectionInput;
}

/// Read snapshot, input draft, and effects belonging to this screen.
@freezed
abstract class ShippingInspectionViewState with _$ShippingInspectionViewState {
  /// Screen-owned data, input, and effects.
  const factory ShippingInspectionViewState({
    NavigationIntent? navigationIntent,
    @Default('') String search,
    @Default('') String quantity,
    int? ownerOrgId,
    int? lotId,
    int? stockStatusId,
    String? error,
    int? sourceLocationId,
    int? upstreamOrderId,
    @Default(false) bool shipmentConfirmed,
    @Default(false) bool confirmationRequired,
    int? reservationId,
    @Default(false) bool allocationBusy,
    @Default([]) List<LogisticsStock> stocks,
    @Default([]) List<LogisticsReservation> reservations,

    LogisticsMasters? masters,
    @Default(false) bool busy,
    @Default(false) bool resultSaved,
    @Default([]) List<LogisticsCandidate> candidates,
    LogisticsCandidate? candidate,
    LogisticsWorkOrder? order,
    int? partnerId,
    int? destinationOfficeId,
    @Default([]) List<LogisticsWorkOrder> upstreamOrders,
  }) = _ShippingInspectionViewState;
  const ShippingInspectionViewState._();

  /// Master choices supplied to partner and result screens.
  List<LogisticsMaster> get organizations => masters?.organizations ?? const [];

  /// Referenced location choices.
  List<LogisticsMaster> get locations => masters?.locations ?? const [];

  /// Referenced lot choices, including unnamed lots.
  List<LogisticsMaster> get lots => masters?.lots ?? const [];

  /// Stock-state choices independent of TC/DC.
  List<LogisticsMaster> get statuses => masters?.stockStatuses ?? const [];

  /// Direct consignees belonging to the selected counterparty.
  List<LogisticsMaster> get destinations =>
      masters?.offices.where((row) => row.orgId == partnerId).toList(growable: false) ?? const [];
}

/// Owns screen reads and updates through its Repository Interface.
@riverpod
final class ShippingInspectionViewModel extends _$ShippingInspectionViewModel {
  final _effects = UiEffectIdSequence('shipping-inspection');
  int _allocationGeneration = 0;
  int _generation = 0;
  int _readGeneration = 0;
  String? _pendingSignature;
  String? _pendingKey;
  Future<bool> Function()? _pendingRequest;
  ShippingRepository get _repository => ref.read(shippingRepositoryProvider);

  @override
  ShippingInspectionViewState build(ShippingInspectionInput input) {
    _generation++;
    _pendingSignature = _pendingKey = null;
    _pendingRequest = null;
    ref.onDispose(() {
      _generation++;
      _readGeneration++;
    });
    ref.watch(shippingRepositoryProvider);
    unawaited(
      Future<void>.microtask(() async {
        if (ref.mounted) await load();
      }),
    );
    return ShippingInspectionViewState(partnerId: input.partnerId, destinationOfficeId: input.destinationOfficeId);
  }

  /// Loads this screen independently; plan creation remains an explicit action.
  Future<bool> load() => _read((generation) async {
    final repository = _repository;
    final masters = await repository.masters();
    if (!_active(generation)) return;
    final candidates = await repository.shipments(input.partnerId, input.destinationOfficeId);
    if (!_active(generation)) return;
    state = state.copyWith(masters: masters, candidates: candidates);
  });

  /// Derives visible choices from the screen snapshot and local search.
  List<LogisticsCandidate> visibleRows() => state.candidates
      .where((row) => '${row.itemLabel} ${row.voucherNumber}'.toLowerCase().contains(state.search.toLowerCase()))
      .toList(growable: false);

  /// Filters only the visible screen list.
  void search(String value) => state = state.copyWith(search: value);

  /// Edits the screen-owned quantity input.
  void setQuantity(String value) {
    state = state.copyWith(quantity: value, error: null, shipmentConfirmed: false, confirmationRequired: false);
  }

  /// Edits the screen-owned ownerOrgId input.
  void setOwnerOrgId(int? value) {
    _allocationGeneration++;
    state = state.copyWith(
      ownerOrgId: value,
      error: null,
      shipmentConfirmed: false,
      confirmationRequired: false,
      reservationId: null,
      stocks: [],
      reservations: [],
      allocationBusy: false,
    );
  }

  /// Edits the screen-owned lotId input.
  void setLotId(int? value) {
    state = state.copyWith(
      lotId: value,
      error: null,
      shipmentConfirmed: false,
      confirmationRequired: false,
      reservationId: null,
    );
  }

  /// Edits the screen-owned stockStatusId input.
  void setStockStatusId(int? value) {
    state = state.copyWith(
      stockStatusId: value,
      error: null,
      shipmentConfirmed: false,
      confirmationRequired: false,
      reservationId: null,
    );
  }

  /// Edits the screen-owned sourceLocationId input.
  void setSourceLocationId(int? value) {
    state = state.copyWith(
      sourceLocationId: value,
      error: null,
      shipmentConfirmed: false,
      confirmationRequired: false,
      reservationId: null,
    );
  }

  /// Changes the explicitly linked receiving plan.
  void setUpstreamOrderId(int? value) =>
      state = state.copyWith(upstreamOrderId: value, shipmentConfirmed: false, confirmationRequired: false);

  /// Records the operator's inspection confirmation for this one selected detail.
  void confirmShipment({required bool value}) =>
      state = state.copyWith(shipmentConfirmed: value, confirmationRequired: false);

  /// Selects a single candidate inside the inspection screen.
  Future<void> choose(LogisticsCandidate candidate) async {
    await chooseCandidate(candidate);
  }

  /// Creates or reads the work plan without recording a result.
  Future<void> prepare() async {
    await _prepareOrder(upstreamOrderId: state.upstreamOrderId);
  }

  /// Reloads persisted partial progress rather than resubmitting work.
  Future<void> refresh() async {
    await _refreshProgress();
    if (ref.mounted) state = state.copyWith(shipmentConfirmed: false, confirmationRequired: false);
  }

  /// Creates an unnamed lot through its Repository Interface and selects the returned reference.
  Future<void> createLot() async {
    final id = await _createLot();
    if (ref.mounted && id != null) {
      state = state.copyWith(lotId: id, reservationId: null, shipmentConfirmed: false, confirmationRequired: false);
    }
  }

  /// Validates local input and confirms exactly one partial result.
  Future<void> submit() async {
    if (!state.shipmentConfirmed) {
      state = state.copyWith(confirmationRequired: true);
      return;
    }
    final quantity = int.tryParse(state.quantity.trim());
    if (quantity == null ||
        quantity < 1 ||
        quantity > 9007199254740991 ||
        state.ownerOrgId == null ||
        state.lotId == null ||
        state.stockStatusId == null ||
        state.sourceLocationId == null) {
      state = state.copyWith(error: 'invalid_input');
      return;
    }
    if (state.reservationId != null && !eligibleReservations().any((row) => row.id == state.reservationId)) {
      state = state.copyWith(error: 'invalid_input');
      return;
    }
    await _submitResult(
      quantity: quantity,
      ownerOrgId: state.ownerOrgId!,
      lotId: state.lotId!,
      stockStatusId: state.stockStatusId!,
      sourceLocationId: state.sourceLocationId!,
      reservationId: state.reservationId,
    );
  }

  /// Derives reservations that still own the selected source stock dimensions.
  List<LogisticsReservation> eligibleReservations() {
    final candidate = state.candidate;
    if (candidate == null) return const [];
    return state.reservations
        .where(
          (reservation) =>
              !reservation.released &&
              reservation.voucherDetailId == candidate.id &&
              reservation.allocations.any(
                (slot) =>
                    slot.quantity > 0 &&
                    state.stocks.any(
                      (stock) =>
                          stock.id == slot.stockBalanceId &&
                          stock.itemVariantId == candidate.itemVariantId &&
                          stock.ownerOrgId == state.ownerOrgId &&
                          stock.lotId == state.lotId &&
                          stock.stockStatusId == state.stockStatusId &&
                          stock.locationId == state.sourceLocationId,
                    ),
              ),
        )
        .toList(growable: false);
  }

  /// Selects only a current matching allocation identity.
  void selectReservation(int? value) {
    if (value != null && !eligibleReservations().any((row) => row.id == value)) return;
    state = state.copyWith(reservationId: value, shipmentConfirmed: false, confirmationRequired: false);
  }

  /// Loads an allocation snapshot owned by this screen, fencing stale owner changes.
  Future<void> loadAllocations() async {
    final owner = state.ownerOrgId;
    if (owner == null || state.allocationBusy) return;
    final generation = ++_allocationGeneration;
    state = state.copyWith(allocationBusy: true, error: null, reservationId: null);
    try {
      final result = await allocations(owner);
      if (ref.mounted && generation == _allocationGeneration) {
        state = state.copyWith(stocks: result.stocks, reservations: result.reservations, allocationBusy: false);
      }
    } on Object catch (error, stackTrace) {
      if (!ref.mounted || generation != _allocationGeneration) return;
      if (error is! LogisticsFailure) {
        ref
            .read(appLoggerProvider)
            .error(
              AppLogEvent.logisticsOperationUnexpected,
              error,
              stackTrace,
              context: AppLogContext(attributes: {'workflow': 'shipping', 'phase': 'allocations'}),
            );
      }
      state = state.copyWith(
        allocationBusy: false,
        error: error is LogisticsFailure ? error.code : 'unexpected_failure',
      );
    }
  }

  /// Requests a typed back operation executed by the View.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effects.next()));

  /// Retries the current stage's read without creating a new result.
  Future<void> reload() async {
    final pending = _pendingRequest;
    if (pending != null) {
      await pending();
      return;
    }
    await load();
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }

  /// Selects one voucher detail, never a batch of unrelated goods.
  Future<bool> chooseCandidate(LogisticsCandidate candidate) async {
    if (state.busy || !state.candidates.any((row) => row.id == candidate.id)) return false;
    if (_pendingSignature != null) {
      state = state.copyWith(error: 'request.in_progress');
      return false;
    }
    _generation++;
    _allocationGeneration++;
    state = ShippingInspectionViewState(
      masters: state.masters,
      candidates: state.candidates,
      search: state.search,
      partnerId: state.partnerId,
      destinationOfficeId: state.destinationOfficeId,
      candidate: candidate,
      quantity: candidate.quantityText,
    );
    if (candidate.workOrderId != null || candidate.stockType == 'DC') return await _prepareOrder();
    return await _read((generation) async {
      final orders = await _repository.receiptOrders(candidate);
      if (_active(generation)) state = state.copyWith(upstreamOrders: orders);
    });
  }

  Future<bool> _prepareOrder({int? upstreamOrderId}) async {
    final candidate = state.candidate;
    if (candidate == null) return false;
    if (candidate.stockType == 'TC2' && candidate.workOrderId == null && upstreamOrderId == null) {
      state = state.copyWith(error: 'invalid_input');
      return false;
    }

    return await _mutate(
      'prepare:${candidate.id}:$upstreamOrderId',
      (key) => _repository.prepare(candidate, key, upstreamWorkOrderId: upstreamOrderId),
      (order) {
        state = state.copyWith(
          order: order,
          candidate: candidate.copyWith(workOrderId: order.id),
        );
      },
    );
  }

  Future<bool> _refreshProgress() async {
    final candidate = state.candidate;
    final order = state.order;
    if (candidate == null || order == null) return await load();
    return await _mutate(
      'refresh:${order.id}',
      (key) => _repository.prepare(candidate.copyWith(workOrderId: order.id), key),
      (updated) {
        state = state.copyWith(order: updated);
      },
    );
  }

  Future<int?> _createLot() async {
    int? id;
    await _mutate('lot:new', (key) => _repository.createUnnamedLot(key), (lot) {
      final masters = state.masters;
      state = state.copyWith(
        lotId: lot.id,
        masters: masters?.copyWith(lots: [...masters.lots, lot]),
      );
      id = lot.id;
    });
    return id;
  }

  Future<bool> _submitResult({
    required int quantity,
    required int ownerOrgId,
    required int lotId,
    required int stockStatusId,
    required int sourceLocationId,
    int? reservationId,
  }) async {
    final order = state.order;
    final candidate = state.candidate;
    const kind = 'shipping';
    if (order == null || candidate == null || !order.steps.any((step) => step.kind == kind)) {
      state = state.copyWith(error: 'invalid_input');
      return false;
    }
    final command = LogisticsWorkCommand(
      workOrderId: order.id,
      kind: kind,
      quantity: quantity,
      ownerOrgId: ownerOrgId,
      lotId: lotId,
      stockStatusId: stockStatusId,
      sourceLocationId: sourceLocationId,
      reservationId: reservationId,
    );
    return await _mutate('result:$command', (key) => _repository.ship(command, key), (_) async {
      final unchanged =
          state.quantity.trim() == quantity.toString() &&
          state.ownerOrgId == ownerOrgId &&
          state.lotId == lotId &&
          state.stockStatusId == stockStatusId &&
          state.sourceLocationId == sourceLocationId &&
          state.reservationId == reservationId;
      state = state.copyWith(
        resultSaved: true,
        quantity: unchanged ? '' : state.quantity,
        error: null,
        shipmentConfirmed: false,
        confirmationRequired: false,
        reservationId: null,
      );
      await refresh();
    });
  }

  /// Returns a screen-owned allocation snapshot without a second mutable cache.
  Future<LogisticsAllocations> allocations(int ownerOrgId) => _repository.allocations(ownerOrgId);

  bool _active(int generation) => ref.mounted && generation == _readGeneration;
  Future<bool> _read(Future<void> Function(int generation) action) async {
    final generation = ++_readGeneration;
    state = state.copyWith(busy: true, error: null, resultSaved: false);
    try {
      await action(generation);
      if (!_active(generation)) return false;
      state = state.copyWith(busy: false);
      return true;
    } on Object catch (error, stackTrace) {
      if (!_active(generation)) return false;
      if (error is LogisticsFailure) {
        state = state.copyWith(busy: false, error: error.code);
      } else {
        ref
            .read(appLoggerProvider)
            .error(
              AppLogEvent.logisticsOperationUnexpected,
              error,
              stackTrace,
              context: AppLogContext(attributes: {'workflow': 'shipping', 'phase': 'action'}),
            );
        state = state.copyWith(busy: false, error: 'unexpected_failure');
      }
      return false;
    }
  }

  /// Retries the immutable pending request after an unknown outcome.
  Future<void> retryPending() async {
    await _pendingRequest?.call();
  }

  Future<bool> _mutate<T>(
    String signature,
    Future<T> Function(String key) request,
    FutureOr<void> Function(T) apply,
  ) async {
    if (_pendingSignature != null) {
      if (_pendingSignature != signature) {
        state = state.copyWith(error: 'request.in_progress');
        return false;
      }
      return await _pendingRequest!();
    }
    final key = ref.read(logisticsOperationIdFactoryProvider)();
    final generation = _generation;
    _pendingSignature = signature;
    _pendingKey = key;
    Future<bool> execute() async {
      _readGeneration++;
      state = state.copyWith(busy: true, error: null);
      try {
        final result = await request(key);
        if (!ref.mounted || generation != _generation || _pendingKey != key) return false;
        _pendingSignature = _pendingKey = null;
        _pendingRequest = null;
        state = state.copyWith(busy: false);
        await apply(result);
        return true;
      } on LogisticsFailure catch (error) {
        if (!ref.mounted || generation != _generation || _pendingKey != key) return false;
        state = state.copyWith(busy: false, error: error.code);
        if (error.outcome == LogisticsFailureOutcome.notApplied) {
          _pendingSignature = _pendingKey = null;
          _pendingRequest = null;
        }
        return false;
      } on Object catch (error, stackTrace) {
        if (!ref.mounted || generation != _generation || _pendingKey != key) return false;
        ref
            .read(appLoggerProvider)
            .error(
              AppLogEvent.logisticsOperationUnexpected,
              error,
              stackTrace,
              context: AppLogContext(attributes: {'workflow': 'shipping', 'phase': 'update'}),
            );
        state = state.copyWith(busy: false, error: 'unexpected_failure');
        return false;
      }
    }

    _pendingRequest = execute;
    return await execute();
  }
}
