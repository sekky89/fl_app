import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/app/composition/shipping/shipping_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/shipping/shipping_repository.dart';
import 'package:fl_app/ui/shipping/flow/contracts/destination_flow_contract.dart';
import 'package:fl_app/ui/shipping/flow/contracts/inspection_flow_contract.dart';
import 'package:fl_app/ui/shipping/flow/contracts/partner_flow_contract.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shipping_flow_store.freezed.dart';
part 'shipping_flow_store.g.dart';

/// Typed declared stages of the shipping flow.
enum ShippingStage {
  /// The partner stage.
  partner,

  /// The destination stage.
  destination,

  /// The inspection stage.
  inspection,
}

/// Immutable business selections belonging only to shipping.
@freezed
abstract class ShippingFlowState
    with _$ShippingFlowState
    implements ShippingPartnerData, ShippingDestinationData, ShippingInspectionData {
  /// Creates this flow's transient business snapshot.
  const factory ShippingFlowState({
    LogisticsMasters? masters,
    @Default(false) bool busy,
    String? error,
    @Default(false) bool resultSaved,
    @Default([]) List<LogisticsCandidate> candidates,
    LogisticsCandidate? candidate,
    LogisticsWorkOrder? order,
    int? partnerId,
    int? destinationOfficeId,
    @Default([]) List<LogisticsWorkOrder> upstreamOrders,
  }) = _ShippingFlowState;
  const ShippingFlowState._();

  /// Master choices supplied to partner and result screens.
  @override
  List<LogisticsMaster> get organizations => masters?.organizations ?? const [];

  /// Referenced location choices.
  @override
  List<LogisticsMaster> get locations => masters?.locations ?? const [];

  /// Referenced lot choices, including unnamed lots.
  @override
  List<LogisticsMaster> get lots => masters?.lots ?? const [];

  /// Stock-state choices independent of TC/DC.
  @override
  List<LogisticsMaster> get statuses => masters?.stockStatuses ?? const [];

  /// Direct consignees belonging to the selected counterparty.
  @override
  List<LogisticsMaster> get destinations =>
      masters?.offices.where((row) => row.orgId == partnerId).toList(growable: false) ?? const [];
}

/// Owns shipping selections and logical mutation identities until flow exit.
@riverpod
final class ShippingFlowStore extends _$ShippingFlowStore {
  int _generation = 0;
  final Map<String, String> _keys = {};
  ShippingRepository get _repository => ref.read(shippingRepositoryProvider);
  @override
  ShippingFlowState build() {
    _generation++;
    _keys.clear();
    ref.watch(shippingRepositoryProvider);
    return const ShippingFlowState();
  }

  /// Loads masters when the route host activates this flow.
  Future<bool> initialize() => _read((generation) async {
    final masters = await _repository.masters();
    if (_active(generation)) state = state.copyWith(masters: masters);
  });

  /// Resolves a declared step in the immutable login-session route graph.
  String routeForStage(ShippingStage stage) {
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) throw StateError('Login session ended');
    return session.configuration.workflows
        .singleWhere((entry) => entry.workflowId == 'shipping')
        .steps
        .singleWhere((step) => step.stepId == stage.name)
        .routeId;
  }

  /// Changes the counterparty and invalidates every dependent selection.
  Future<bool> choosePartner(int id) async {
    if (state.busy || !state.organizations.any((row) => row.id == id)) return false;
    _generation++;
    state = state.copyWith(
      partnerId: id,
      destinationOfficeId: null,
      candidates: [],
      candidate: null,
      order: null,
      error: null,
      resultSaved: false,
    );
    return true;
  }

  /// Chooses the direct consignee before loading its inspection details.
  Future<bool> chooseDestination(int id) async {
    if (state.busy || state.partnerId == null || !state.destinations.any((row) => row.id == id)) return false;
    _generation++;
    state = state.copyWith(
      destinationOfficeId: id,
      candidates: [],
      candidate: null,
      order: null,
      upstreamOrders: [],
      error: null,
      resultSaved: false,
    );
    return await _read((generation) async {
      final candidates = await _repository.shipments(state.partnerId!, id);
      if (_active(generation)) state = state.copyWith(candidates: candidates);
    });
  }

  /// Reloads this flow's current candidate scope after an explicit retry.
  Future<bool> reloadCandidates() async {
    if (state.partnerId == null || state.destinationOfficeId == null) return false;
    return await _read((generation) async {
      final candidates = await _repository.shipments(state.partnerId!, state.destinationOfficeId!);
      if (_active(generation)) state = state.copyWith(candidates: candidates);
    });
  }

  /// Selects one voucher detail, never a batch of unrelated goods.
  Future<bool> chooseCandidate(LogisticsCandidate candidate) async {
    if (state.busy || !state.candidates.any((row) => row.id == candidate.id)) return false;
    _generation++;
    state = state.copyWith(candidate: candidate, order: null, upstreamOrders: [], error: null, resultSaved: false);
    if (candidate.workOrderId != null || candidate.stockType == 'DC') return await prepare();
    return await _read((generation) async {
      final orders = await _repository.receiptOrders(candidate);
      if (_active(generation)) state = state.copyWith(upstreamOrders: orders);
    });
  }

  /// Creates a plan only after this flow's prerequisite selections.
  Future<bool> prepare({int? upstreamOrderId}) async {
    final candidate = state.candidate;
    if (candidate == null || state.busy) return false;
    if (candidate.stockType == 'TC2' && candidate.workOrderId == null && upstreamOrderId == null) {
      state = state.copyWith(error: 'invalid_input');
      return false;
    }
    return await _update('prepare:${candidate.id}:$upstreamOrderId', (key, generation) async {
      final order = await _repository.prepare(candidate, key, upstreamWorkOrderId: upstreamOrderId);
      if (_active(generation)) {
        state = state.copyWith(
          order: order,
          candidate: candidate.copyWith(workOrderId: order.id),
        );
      }
    });
  }

  /// Refreshes progress without replaying a stock mutation.
  Future<bool> refresh() async {
    final candidate = state.candidate;
    final order = state.order;
    if (candidate == null || order == null) return false;
    return await _read((generation) async {
      final updated = await _repository.prepare(
        candidate.copyWith(workOrderId: order.id),
        ref.read(logisticsOperationIdFactoryProvider)(),
      );
      if (_active(generation)) state = state.copyWith(order: updated);
    });
  }

  /// Creates a referenced unnamed lot and returns its identity to the result screen.
  Future<int?> createLot() async {
    int? id;
    await _update('lot:new', (key, generation) async {
      final lot = await _repository.createUnnamedLot(key);
      if (_active(generation) && state.masters != null) {
        state = state.copyWith(masters: state.masters!.copyWith(lots: [...state.lots, lot]));
        id = lot.id;
      }
    });
    return id;
  }

  /// Records one partial shipping result and reloads the same work order.
  Future<bool> submit({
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
    final accepted = await _update('result:$command', (key, generation) async {
      await _repository.ship(command, key);
      final updated = await _repository.prepare(candidate.copyWith(workOrderId: order.id), key);
      if (_active(generation)) state = state.copyWith(order: updated);
    });
    if (accepted) state = state.copyWith(resultSaved: true);
    return accepted;
  }

  /// Returns a screen-owned allocation snapshot without caching it in the flow.
  Future<({List<LogisticsStock> stocks, List<LogisticsReservation> reservations})> allocations(int ownerOrgId) =>
      _repository.allocations(ownerOrgId);

  bool _active(int generation) => ref.mounted && generation == _generation;
  Future<bool> _read(Future<void> Function(int generation) action) async {
    if (state.busy) return false;
    final generation = _generation;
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

  Future<bool> _update(String signature, Future<void> Function(String key, int generation) action) async {
    if (state.busy) return false;
    final generation = _generation;
    final key = _keys.putIfAbsent(signature, ref.read(logisticsOperationIdFactoryProvider));
    final result = await _read((generation) => action(key, generation));
    if (!_active(generation)) return false;
    if (result ||
        ![
          'unavailable',
          'server.unavailable',
          'request.in_progress',
          'request.expired_idempotency_key',
          'unexpected_failure',
        ].contains(state.error)) {
      _keys.remove(signature);
    }
    return result;
  }
}
