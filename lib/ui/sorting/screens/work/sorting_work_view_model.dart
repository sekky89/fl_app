import 'dart:async';

import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/app/composition/sorting/sorting_providers.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/sorting/sorting_repository.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sorting_work_view_model.freezed.dart';
part 'sorting_work_view_model.g.dart';

/// Inputs and navigation effects scoped to the sorting work screen.
@freezed
abstract class SortingWorkInput with _$SortingWorkInput {
  /// Identifiers and small conditions decoded at the route boundary.
  const factory SortingWorkInput({
    required int partnerId,
    required int candidateId,
    required int destinationOfficeId,
    required bool containerSorting,
  }) = _SortingWorkInput;
}

/// Read snapshot, input draft, and effects belonging to this screen.
@freezed
abstract class SortingWorkViewState with _$SortingWorkViewState {
  /// Screen-owned data, input, and effects.
  const factory SortingWorkViewState({
    NavigationIntent? navigationIntent,
    @Default('') String quantity,
    int? ownerOrgId,
    int? lotId,
    int? stockStatusId,
    String? error,
    int? sourceLocationId,
    int? destinationLocationId,
    @Default('') String containerCode,

    LogisticsMasters? masters,
    @Default(false) bool busy,
    @Default(false) bool resultSaved,
    @Default([]) List<LogisticsCandidate> candidates,
    LogisticsCandidate? candidate,
    LogisticsWorkOrder? order,
    int? partnerId,
    int? destinationOfficeId,
    @Default(false) bool containerSorting,
  }) = _SortingWorkViewState;
  const SortingWorkViewState._();

  /// Master choices supplied to partner and result screens.
  List<LogisticsMaster> get organizations => masters?.organizations ?? const [];

  /// Referenced location choices.
  List<LogisticsMaster> get locations => masters?.locations ?? const [];

  /// Referenced lot choices, including unnamed lots.
  List<LogisticsMaster> get lots => masters?.lots ?? const [];

  /// Stock-state choices independent of TC/DC.
  List<LogisticsMaster> get statuses => masters?.stockStatuses ?? const [];

  /// Possible direct consignees.
  List<LogisticsMaster> get destinations => masters?.offices ?? const [];
}

/// Owns screen reads and updates through its Repository Interface.
@riverpod
final class SortingWorkViewModel extends _$SortingWorkViewModel {
  final _effects = UiEffectIdSequence('sorting-work');
  int _generation = 0;
  int _readGeneration = 0;
  String? _pendingSignature;
  String? _pendingKey;
  Future<bool> Function()? _pendingRequest;
  SortingRepository get _repository => ref.read(sortingRepositoryProvider);

  @override
  SortingWorkViewState build(SortingWorkInput input) {
    _generation++;
    _pendingSignature = _pendingKey = null;
    _pendingRequest = null;
    ref.onDispose(() {
      _generation++;
      _readGeneration++;
    });
    ref.watch(sortingRepositoryProvider);
    unawaited(
      Future<void>.microtask(() async {
        if (ref.mounted) await load();
      }),
    );
    return SortingWorkViewState(
      partnerId: input.partnerId,
      destinationOfficeId: input.destinationOfficeId,
      containerSorting: input.containerSorting,
    );
  }

  /// Loads this screen independently; plan creation remains an explicit action.
  Future<bool> load() => _read((generation) async {
    final repository = _repository;
    final masters = await repository.masters();
    if (!_active(generation)) return;
    final candidates = await repository.sortingTargets(input.partnerId);
    if (!_active(generation)) return;
    final candidate = candidates.where((row) => row.id == input.candidateId).firstOrNull;
    if (candidate == null) throw const LogisticsFailure('invalid_input');
    final initialLoad = state.candidate == null;
    state = state.copyWith(
      masters: masters,
      candidates: candidates,
      candidate: candidate,
      quantity: initialLoad ? candidate.quantityText : state.quantity,
    );
  });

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

  /// Edits the screen-owned sourceLocationId input.
  void setSourceLocationId(int? value) {
    state = state.copyWith(sourceLocationId: value, error: null);
  }

  /// Edits the screen-owned destinationLocationId input.
  void setDestinationLocationId(int? value) {
    state = state.copyWith(destinationLocationId: value, error: null);
  }

  /// Edits the screen-owned containerCode input.
  void setContainerCode(String value) {
    state = state.copyWith(containerCode: value, error: null);
  }

  /// Creates or reads the work plan without recording a result.
  Future<void> prepare() async {
    await _prepareOrder();
  }

  /// Reloads persisted partial progress rather than resubmitting work.
  Future<void> refresh() async {
    await _refreshProgress();
  }

  /// Creates an unnamed lot through its Repository Interface and selects the returned reference.
  Future<void> createLot() async {
    final id = await _createLot();
    if (ref.mounted && id != null) state = state.copyWith(lotId: id);
  }

  /// Validates local input and confirms exactly one partial result.
  Future<void> submit() async {
    final quantity = int.tryParse(state.quantity.trim());
    if (quantity == null ||
        quantity < 1 ||
        quantity > 9007199254740991 ||
        state.ownerOrgId == null ||
        state.lotId == null ||
        state.stockStatusId == null ||
        state.sourceLocationId == null ||
        state.destinationLocationId == null ||
        state.sourceLocationId == state.destinationLocationId) {
      state = state.copyWith(error: 'invalid_input');
      return;
    }

    await _submitResult(
      quantity: quantity,
      ownerOrgId: state.ownerOrgId!,
      lotId: state.lotId!,
      stockStatusId: state.stockStatusId!,
      sourceLocationId: state.sourceLocationId!,
      destinationLocationId: state.destinationLocationId!,
      containerCode: state.containerCode.trim().isEmpty ? null : state.containerCode.trim(),
    );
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
    if (state.order == null) {
      await load();
    } else {
      await _refreshProgress();
    }
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }

  Future<bool> _prepareOrder() async {
    final candidate = state.candidate;
    if (candidate == null) return false;
    final sorting = state.containerSorting;
    return await _mutate(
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
    required int destinationLocationId,
    String? containerCode,
  }) async {
    final order = state.order;
    final candidate = state.candidate;
    final kind = state.containerSorting ? 'container_sorting' : 'sorting';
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
      destinationLocationId: destinationLocationId,
      deliveryToOfficeId: state.destinationOfficeId,
      containerCode: containerCode,
    );
    return await _mutate('result:$command', (key) => _repository.sort(command, key), (_) async {
      final unchanged =
          state.quantity.trim() == quantity.toString() &&
          state.ownerOrgId == ownerOrgId &&
          state.lotId == lotId &&
          state.stockStatusId == stockStatusId &&
          state.sourceLocationId == sourceLocationId &&
          state.destinationLocationId == destinationLocationId;
      state = state.copyWith(resultSaved: true, quantity: unchanged ? '' : state.quantity, error: null);
      await refresh();
    });
  }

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
              context: AppLogContext(attributes: {'workflow': 'sorting', 'phase': 'action'}),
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
              context: AppLogContext(attributes: {'workflow': 'sorting', 'phase': 'update'}),
            );
        state = state.copyWith(busy: false, error: 'unexpected_failure');
        return false;
      }
    }

    _pendingRequest = execute;
    return await execute();
  }
}
