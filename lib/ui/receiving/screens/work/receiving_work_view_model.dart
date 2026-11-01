import 'dart:async';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/app/composition/receiving/receiving_providers.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/receiving/receiving_repository.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'receiving_work_view_model.freezed.dart';
part 'receiving_work_view_model.g.dart';

/// Immutable identity supplied by the routing boundary.
@freezed
abstract class ReceivingWorkInput with _$ReceivingWorkInput {
  /// Creates the screen's validated route inputs.
  const factory ReceivingWorkInput({required int partnerId, required int candidateId}) = _ReceivingWorkInput;
}

/// Data, draft and effects owned by this work screen alone.
@freezed
abstract class ReceivingWorkViewState with _$ReceivingWorkViewState {
  /// Creates a screen snapshot without any shared workflow state.
  const factory ReceivingWorkViewState({
    LogisticsMasters? masters,
    LogisticsCandidate? candidate,
    LogisticsWorkOrder? order,
    @Default(false) bool busy,
    @Default(false) bool resultSaved,
    String? error,

    NavigationIntent? navigationIntent,
    @Default('') String quantity,
    int? ownerOrgId,
    int? lotId,
    int? stockStatusId,
    int? destinationLocationId,
    @Default(false) bool containerSorting,
  }) = _ReceivingWorkViewState;
  const ReceivingWorkViewState._();

  /// Organizations usable in the work form.
  List<LogisticsMaster> get organizations => masters?.organizations ?? const [];

  /// Location choices for the current snapshot.
  List<LogisticsMaster> get locations => masters?.locations ?? const [];

  /// Lot choices for the current snapshot.
  List<LogisticsMaster> get lots => masters?.lots ?? const [];

  /// Stock status choices for the current snapshot.
  List<LogisticsMaster> get statuses => masters?.stockStatuses ?? const [];
}

/// Owns this screen's reads, updates, retry identities and immutable draft.
@riverpod
final class ReceivingWorkViewModel extends _$ReceivingWorkViewModel {
  final _effects = UiEffectIdSequence('receiving-work');
  int _generation = 0;
  int _loadGeneration = 0;
  String? _pendingSignature;
  String? _pendingKey;
  Future<bool> Function()? _pendingRequest;
  ReceivingRepository get _repository => ref.read(receivingRepositoryProvider);

  @override
  ReceivingWorkViewState build(ReceivingWorkInput input) {
    _generation++;
    _loadGeneration++;
    _pendingSignature = _pendingKey = null;
    _pendingRequest = null;
    ref.watch(receivingRepositoryProvider);
    ref.onDispose(() {
      _generation++;
      _loadGeneration++;
    });
    final generation = _generation;
    scheduleMicrotask(() {
      if (ref.mounted && generation == _generation) unawaited(reload());
    });
    return const ReceivingWorkViewState();
  }

  /// Retries a retained mutation before reloading the selected candidate.
  Future<void> reload() async {
    final pending = _pendingRequest;
    if (pending != null) {
      await pending();
      return;
    }
    final generation = ++_loadGeneration;
    state = state.copyWith(busy: true, error: null);
    try {
      final repository = _repository;
      final masters = await repository.masters();
      if (!ref.mounted || generation != _loadGeneration) return;
      final candidates = await repository.arrivals(input.partnerId);
      final candidate = candidates.where((row) => row.id == input.candidateId).firstOrNull;
      if (!ref.mounted || generation != _loadGeneration) return;
      state = state.copyWith(
        masters: masters,
        candidate: candidate,
        quantity: state.candidate == null && state.quantity.isEmpty && candidate != null
            ? candidate.quantityText
            : state.quantity,
        busy: false,
        error: candidate == null ? 'invalid_input' : null,
      );
    } on LogisticsFailure catch (error) {
      if (ref.mounted && generation == _loadGeneration) state = state.copyWith(busy: false, error: error.code);
    } on Object catch (error, stackTrace) {
      if (!ref.mounted || generation != _loadGeneration) return;
      ref
          .read(appLoggerProvider)
          .error(
            AppLogEvent.logisticsOperationUnexpected,
            error,
            stackTrace,
            context: AppLogContext(attributes: {'workflow': 'receiving', 'phase': 'read'}),
          );
      state = state.copyWith(busy: false, error: 'unexpected_failure');
    }
  }

  /// Creates a plan only after an explicit operator action.
  Future<void> prepare() async {
    final candidate = state.candidate;
    if (candidate == null) return;
    final sorting = state.containerSorting;
    await _mutate(
      'prepare:${candidate.id}:$sorting',
      (key) => _repository.prepare(candidate, key, containerSorting: sorting),
      (order) {
        state = state.copyWith(
          order: order,
          candidate: candidate.copyWith(workOrderId: order.id),
        );
      },
    );
  }

  /// Refreshes the existing plan using a separate logical request identity.
  Future<void> refresh() async {
    final candidate = state.candidate;
    final order = state.order;
    if (candidate == null || order == null) {
      await reload();
      return;
    }
    await _mutate('refresh:${order.id}', (key) => _repository.prepare(candidate.copyWith(workOrderId: order.id), key), (
      updated,
    ) {
      state = state.copyWith(order: updated);
    });
  }

  /// Creates one lot and applies its result once even when callers share completion.
  Future<void> createLot() async {
    await _mutate('lot:new', (key) => _repository.createUnnamedLot(key), (lot) {
      final masters = state.masters;
      state = state.copyWith(
        lotId: lot.id,
        masters: masters?.copyWith(lots: [...masters.lots, lot]),
      );
    });
  }

  Future<bool> _submit({
    required int quantity,
    required int ownerOrgId,
    required int lotId,
    required int stockStatusId,
    required int destinationLocationId,
  }) async {
    final order = state.order;
    if (order == null || !order.steps.any((step) => step.kind == 'receiving')) {
      state = state.copyWith(error: 'invalid_input');
      return false;
    }
    final command = LogisticsWorkCommand(
      workOrderId: order.id,
      kind: 'receiving',
      quantity: quantity,
      ownerOrgId: ownerOrgId,
      lotId: lotId,
      stockStatusId: stockStatusId,
      destinationLocationId: destinationLocationId,
    );
    return await _mutate('result:$command', (key) => _repository.receive(command, key), (_) async {
      final unchanged =
          int.tryParse(state.quantity.trim()) == command.quantity &&
          state.ownerOrgId == command.ownerOrgId &&
          state.lotId == command.lotId &&
          state.stockStatusId == command.stockStatusId &&
          state.destinationLocationId == command.destinationLocationId;
      state = state.copyWith(resultSaved: true, error: null, quantity: unchanged ? '' : state.quantity);
      await refresh();
    });
  }

  /// Explicitly retries the retained request, keeping its original input and ID.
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
      _loadGeneration++;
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
              context: AppLogContext(attributes: {'workflow': 'receiving', 'phase': 'update'}),
            );
        state = state.copyWith(busy: false, error: 'unexpected_failure');
        return false;
      }
    }

    _pendingRequest = execute;
    return await execute();
  }

  /// Edits the screen-owned quantity input.
  void setQuantity(String value) {
    state = state.copyWith(quantity: value, error: null);
  }

  /// Edits the screen-owned ownerOrgId input.
  void setOwnerOrgId(int? value) {
    state = state.copyWith(ownerOrgId: value, error: null);
  }

  /// Edits the screen-owned lotId input.
  void setLotId(int? value) {
    state = state.copyWith(lotId: value, error: null);
  }

  /// Edits the screen-owned stockStatusId input.
  void setStockStatusId(int? value) {
    state = state.copyWith(stockStatusId: value, error: null);
  }

  /// Edits the screen-owned destinationLocationId input.
  void setDestinationLocationId(int? value) {
    state = state.copyWith(destinationLocationId: value, error: null);
  }

  /// Chooses TC2 routing before any receiving plan exists.
  void containerSorting({required bool value}) => state = state.copyWith(containerSorting: value);

  /// Validates local input and confirms exactly one partial result.
  Future<void> submit() async {
    final quantity = int.tryParse(state.quantity.trim());
    if (quantity == null ||
        quantity < 1 ||
        quantity > 9007199254740991 ||
        state.ownerOrgId == null ||
        state.lotId == null ||
        state.stockStatusId == null ||
        state.destinationLocationId == null) {
      state = state.copyWith(error: 'invalid_input');
      return;
    }

    await _submit(
      quantity: quantity,
      ownerOrgId: state.ownerOrgId!,
      lotId: state.lotId!,
      stockStatusId: state.stockStatusId!,
      destinationLocationId: state.destinationLocationId!,
    );
  }

  /// Requests a typed back operation executed by the View.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effects.next()));

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
