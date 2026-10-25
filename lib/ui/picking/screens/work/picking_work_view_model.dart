import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/picking/flow/picking_flow_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'picking_work_view_model.freezed.dart';
part 'picking_work_view_model.g.dart';

/// Inputs and navigation effects scoped to the picking work screen.
@freezed
abstract class PickingWorkViewState with _$PickingWorkViewState {
  /// Creates screen-local input state without copying the flow's business snapshot.
  const factory PickingWorkViewState({
    NavigationIntent? navigationIntent,
    @Default('') String quantity,
    int? ownerOrgId,
    int? lotId,
    int? stockStatusId,
    String? error,
    int? sourceLocationId,
    int? destinationLocationId,
    int? reservationId,
    @Default(false) bool allocationBusy,
    @Default([]) List<LogisticsStock> stocks,
    @Default([]) List<LogisticsReservation> reservations,
  }) = _PickingWorkViewState;
}

/// Owns local screen behavior and delegates business actions to its dedicated flow.
@riverpod
final class PickingWorkViewModel extends _$PickingWorkViewModel {
  final _effects = UiEffectIdSequence('picking-work');
  int _allocationGeneration = 0;
  @override
  PickingWorkViewState build() {
    _allocationGeneration++;
    ref.watch(pickingFlowStoreProvider.notifier);
    ref.listen<int?>(pickingFlowStoreProvider.select((data) => data.candidate?.id), (previous, next) {
      if (previous == next || !ref.mounted) return;
      _allocationGeneration++;
      final candidate = ref.read(pickingFlowStoreProvider).candidate;
      state = PickingWorkViewState(quantity: candidate == null ? '' : candidate.quantity.round().toString());
    });
    final data = ref.read(pickingFlowStoreProvider);
    return PickingWorkViewState(quantity: data.candidate == null ? '' : data.candidate!.quantity.round().toString());
  }

  /// Edits the screen-owned quantity input.
  void setQuantity(String value) {
    state = state.copyWith(quantity: value, error: null);
  }

  /// Edits the screen-owned ownerOrgId input.
  void setOwnerOrgId(int? value) {
    _allocationGeneration++;
    state = state.copyWith(
      ownerOrgId: value,
      error: null,
      reservationId: null,
      stocks: [],
      reservations: [],
      allocationBusy: false,
    );
  }

  /// Edits the screen-owned lotId input.
  void setLotId(int? value) {
    state = state.copyWith(lotId: value, error: null, reservationId: null);
  }

  /// Edits the screen-owned stockStatusId input.
  void setStockStatusId(int? value) {
    state = state.copyWith(stockStatusId: value, error: null, reservationId: null);
  }

  /// Edits the screen-owned sourceLocationId input.
  void setSourceLocationId(int? value) {
    state = state.copyWith(sourceLocationId: value, error: null, reservationId: null);
  }

  /// Edits the screen-owned destinationLocationId input.
  void setDestinationLocationId(int? value) {
    state = state.copyWith(destinationLocationId: value, error: null);
  }

  /// Creates or reads the work plan without recording a result.
  Future<void> prepare() async {
    await ref.read(pickingFlowStoreProvider.notifier).prepare();
  }

  /// Reloads persisted partial progress rather than resubmitting work.
  Future<void> refresh() async {
    await ref.read(pickingFlowStoreProvider.notifier).refresh();
  }

  /// Creates an unnamed lot through the flow and selects the returned reference.
  Future<void> createLot() async {
    final id = await ref.read(pickingFlowStoreProvider.notifier).createLot();
    if (ref.mounted && id != null) state = state.copyWith(lotId: id, reservationId: null);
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
    if (state.reservationId != null && !eligibleReservations().any((row) => row.id == state.reservationId)) {
      state = state.copyWith(error: 'invalid_input');
      return;
    }
    final accepted = await ref
        .read(pickingFlowStoreProvider.notifier)
        .submit(
          quantity: quantity,
          ownerOrgId: state.ownerOrgId!,
          lotId: state.lotId!,
          stockStatusId: state.stockStatusId!,
          sourceLocationId: state.sourceLocationId!,
          destinationLocationId: state.destinationLocationId!,
          reservationId: state.reservationId,
        );
    if (ref.mounted && accepted) state = state.copyWith(quantity: '', error: null, reservationId: null);
  }

  /// Derives reservations that still own the selected source stock dimensions.
  List<LogisticsReservation> eligibleReservations() {
    final candidate = ref.read(pickingFlowStoreProvider).candidate;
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
    state = state.copyWith(reservationId: value);
  }

  /// Loads an allocation snapshot owned by this screen, fencing stale owner changes.
  Future<void> loadAllocations() async {
    final owner = state.ownerOrgId;
    if (owner == null || state.allocationBusy) return;
    final generation = ++_allocationGeneration;
    state = state.copyWith(allocationBusy: true, error: null, reservationId: null);
    try {
      final result = await ref.read(pickingFlowStoreProvider.notifier).allocations(owner);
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
              context: AppLogContext(attributes: {'workflow': 'picking', 'phase': 'allocations'}),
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
    await ref.read(pickingFlowStoreProvider.notifier).refresh();
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
