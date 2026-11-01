import 'dart:async';

import 'package:fl_app/app/composition/labeling/labeling_providers.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/domain/labeling/labeling_repository.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'labeling_print_view_model.freezed.dart';
part 'labeling_print_view_model.g.dart';

/// Inputs and navigation effects scoped to the labeling print screen.
@freezed
abstract class LabelingPrintInput with _$LabelingPrintInput {
  /// Identifiers and small conditions decoded at the route boundary.
  const factory LabelingPrintInput({required int partnerId, required int candidateId}) = _LabelingPrintInput;
}

/// Read snapshot, input draft, and effects belonging to this screen.
@freezed
abstract class LabelingPrintViewState with _$LabelingPrintViewState {
  /// Screen-owned data, input, and effects.
  const factory LabelingPrintViewState({
    NavigationIntent? navigationIntent,
    @Default('') String quantity,
    int? ownerOrgId,
    int? lotId,
    int? stockStatusId,
    String? error,
    int? destinationOfficeId,
    @Default('1') String copies,
    @Default(false) bool printDialogOpened,

    LogisticsMasters? masters,
    @Default(false) bool busy,
    @Default(false) bool resultSaved,
    @Default([]) List<LogisticsCandidate> candidates,
    LogisticsCandidate? candidate,
    LogisticsWorkOrder? order,
    int? partnerId,
  }) = _LabelingPrintViewState;
  const LabelingPrintViewState._();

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
final class LabelingPrintViewModel extends _$LabelingPrintViewModel {
  final _effects = UiEffectIdSequence('labeling-print');
  int _generation = 0;
  int _readGeneration = 0;
  String? _pendingSignature;
  String? _pendingKey;
  Future<bool> Function()? _pendingRequest;
  LabelingRepository get _repository => ref.read(labelingRepositoryProvider);

  @override
  LabelingPrintViewState build(LabelingPrintInput input) {
    _generation++;
    _pendingSignature = _pendingKey = null;
    _pendingRequest = null;
    ref.onDispose(() {
      _generation++;
      _readGeneration++;
    });
    ref.watch(labelingRepositoryProvider);
    unawaited(
      Future<void>.microtask(() async {
        if (ref.mounted) await load();
      }),
    );
    return LabelingPrintViewState(partnerId: input.partnerId);
  }

  /// Loads this screen independently; plan creation remains an explicit action.
  Future<bool> load() => _read((generation) async {
    final repository = _repository;
    final masters = await repository.masters();
    if (!_active(generation)) return;
    final candidates = await repository.labelTargets(input.partnerId);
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

  /// Edits the screen-owned destinationOfficeId input.
  void setDestinationOfficeId(int? value) {
    state = state.copyWith(destinationOfficeId: value, error: null);
  }

  /// Edits the screen-owned copies input.
  void setCopies(String value) {
    state = state.copyWith(copies: value, error: null);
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

  /// Opens a print dialog; it never confirms labeling work automatically.
  Future<void> print() async {
    if (!(state.order?.steps.any((step) => step.kind == 'labeling') ?? false)) {
      state = state.copyWith(error: 'invalid_input');
      return;
    }

    final copies = int.tryParse(state.copies.trim());
    if (copies == null || copies < 1 || copies > 100 || state.destinationOfficeId == null) {
      state = state.copyWith(error: 'invalid_input');
      return;
    }
    final opened = await _printLabels(destinationOfficeId: state.destinationOfficeId!, copies: copies);
    if (ref.mounted) state = state.copyWith(printDialogOpened: opened);
  }

  /// Validates local input and confirms exactly one partial result.
  Future<void> submit() async {
    if (!(state.order?.steps.any((step) => step.kind == 'labeling') ?? false)) {
      state = state.copyWith(error: 'invalid_input');
      return;
    }

    final quantity = int.tryParse(state.quantity.trim());
    if (quantity == null ||
        quantity < 1 ||
        quantity > 9007199254740991 ||
        state.ownerOrgId == null ||
        state.lotId == null ||
        state.stockStatusId == null) {
      state = state.copyWith(error: 'invalid_input');
      return;
    }

    await _submitResult(
      quantity: quantity,
      ownerOrgId: state.ownerOrgId!,
      lotId: state.lotId!,
      stockStatusId: state.stockStatusId!,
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

    return await _mutate('prepare:${candidate.id}:', (key) => _repository.prepare(candidate, key), (order) {
      state = state.copyWith(
        order: order,
        candidate: candidate.copyWith(workOrderId: order.id),
      );
    });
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
  }) async {
    final order = state.order;
    final candidate = state.candidate;
    const kind = 'labeling';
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
    );
    return await _mutate('result:$command', (key) => _repository.confirmLabeling(command, key), (_) async {
      final unchanged =
          state.quantity.trim() == quantity.toString() &&
          state.ownerOrgId == ownerOrgId &&
          state.lotId == lotId &&
          state.stockStatusId == stockStatusId;
      state = state.copyWith(resultSaved: true, quantity: unchanged ? '' : state.quantity, error: null);
      await refresh();
    });
  }

  /// Printing is independent of the explicit labeling result confirmation.
  Future<bool> _printLabels({required int destinationOfficeId, required int copies}) async {
    final candidate = state.candidate;
    final partner = state.organizations.where((row) => row.id == state.partnerId).firstOrNull;
    final destination = state.destinations.where((row) => row.id == destinationOfficeId).firstOrNull;
    if (candidate == null || partner == null || destination == null || copies < 1 || copies > 100) {
      state = state.copyWith(error: 'invalid_input');
      return false;
    }
    return await _read(
      (generation) => _repository.print(
        partner: partner.label,
        item: candidate.itemLabel,
        destination: destination.label,
        copies: copies,
      ),
    );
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
              context: AppLogContext(attributes: {'workflow': 'labeling', 'phase': 'action'}),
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
              context: AppLogContext(attributes: {'workflow': 'labeling', 'phase': 'update'}),
            );
        state = state.copyWith(busy: false, error: 'unexpected_failure');
        return false;
      }
    }

    _pendingRequest = execute;
    return await execute();
  }
}
