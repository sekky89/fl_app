import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/app/composition/putaway/putaway_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/putaway/putaway_repository.dart';
import 'package:fl_app/ui/putaway/flow/contracts/item_flow_contract.dart';
import 'package:fl_app/ui/putaway/flow/contracts/location_flow_contract.dart';
import 'package:fl_app/ui/putaway/flow/contracts/work_flow_contract.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'putaway_flow_store.freezed.dart';
part 'putaway_flow_store.g.dart';

/// Typed declared stages of the putaway flow.
enum PutawayStage {
  /// The item stage.
  item,

  /// The location stage.
  location,

  /// The work stage.
  work,
}

/// Immutable business selections belonging only to putaway.
@freezed
abstract class PutawayFlowState
    with _$PutawayFlowState
    implements PutawayItemData, PutawayLocationData, PutawayWorkData {
  /// Creates this flow's transient business snapshot.
  const factory PutawayFlowState({
    LogisticsMasters? masters,
    @Default(false) bool busy,
    String? error,
    @Default(false) bool resultSaved,
    @Default([]) List<LogisticsCandidate> candidates,
    LogisticsCandidate? candidate,
    LogisticsWorkOrder? order,
    int? sourceLocationId,
    int? destinationLocationId,
  }) = _PutawayFlowState;
  const PutawayFlowState._();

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
}

/// Owns putaway selections and logical mutation identities until flow exit.
@riverpod
final class PutawayFlowStore extends _$PutawayFlowStore {
  int _generation = 0;
  final Map<String, String> _keys = {};
  PutawayRepository get _repository => ref.read(putawayRepositoryProvider);
  @override
  PutawayFlowState build() {
    _generation++;
    _keys.clear();
    ref.watch(putawayRepositoryProvider);
    return const PutawayFlowState();
  }

  /// Loads masters when the route host activates this flow.
  Future<bool> initialize() => _read((generation) async {
    final masters = await _repository.masters();
    if (_active(generation)) state = state.copyWith(masters: masters);
    final candidates = await _repository.placements();
    if (_active(generation)) state = state.copyWith(candidates: candidates);
  });

  /// Resolves a declared step in the immutable login-session route graph.
  String routeForStage(PutawayStage stage) {
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) throw StateError('Login session ended');
    return session.configuration.workflows
        .singleWhere((entry) => entry.workflowId == 'putaway')
        .steps
        .singleWhere((step) => step.stepId == stage.name)
        .routeId;
  }

  /// Stores both placement locations for the selected detail.
  Future<bool> chooseLocations(int source, int destination) async {
    if (state.busy ||
        state.candidate == null ||
        source == destination ||
        !state.locations.any((row) => row.id == source) ||
        !state.locations.any((row) => row.id == destination)) {
      state = state.copyWith(error: 'invalid_input');
      return false;
    }
    state = state.copyWith(sourceLocationId: source, destinationLocationId: destination, error: null);
    return await prepare();
  }

  /// Reloads this flow's current candidate scope after an explicit retry.
  Future<bool> reloadCandidates() async {
    return await _read((generation) async {
      final candidates = await _repository.placements();
      if (_active(generation)) state = state.copyWith(candidates: candidates);
    });
  }

  /// Selects one voucher detail, never a batch of unrelated goods.
  Future<bool> chooseCandidate(LogisticsCandidate candidate) async {
    if (state.busy || !state.candidates.any((row) => row.id == candidate.id)) return false;
    _generation++;
    state = state.copyWith(
      candidate: candidate,
      order: null,
      sourceLocationId: null,
      destinationLocationId: null,
      error: null,
      resultSaved: false,
    );
    return true;
  }

  /// Creates a plan only after this flow's prerequisite selections.
  Future<bool> prepare() async {
    final candidate = state.candidate;
    if (candidate == null || state.busy) return false;

    return await _update('prepare:${candidate.id}', (key, generation) async {
      final order = await _repository.prepare(candidate, key);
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

  /// Records one partial putaway result and reloads the same work order.
  Future<bool> submit({
    required int quantity,
    required int ownerOrgId,
    required int lotId,
    required int stockStatusId,
  }) async {
    final order = state.order;
    final candidate = state.candidate;
    const kind = 'putaway';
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
      sourceLocationId: state.sourceLocationId,
      destinationLocationId: state.destinationLocationId,
    );
    final accepted = await _update('result:$command', (key, generation) async {
      await _repository.putAway(command, key);
      final updated = await _repository.prepare(candidate.copyWith(workOrderId: order.id), key);
      if (_active(generation)) state = state.copyWith(order: updated);
    });
    if (accepted) state = state.copyWith(resultSaved: true);
    return accepted;
  }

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
              context: AppLogContext(attributes: {'workflow': 'putaway', 'phase': 'action'}),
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
