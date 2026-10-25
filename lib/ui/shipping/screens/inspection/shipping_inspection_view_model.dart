import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/shipping/flow/shipping_flow_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shipping_inspection_view_model.freezed.dart';
part 'shipping_inspection_view_model.g.dart';

/// Inputs and navigation effects scoped to the shipping inspection screen.
@freezed
abstract class ShippingInspectionViewState with _$ShippingInspectionViewState {
  /// Creates screen-local input state without copying the flow's business snapshot.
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
  }) = _ShippingInspectionViewState;
}

/// Owns local screen behavior and delegates business actions to its dedicated flow.
@riverpod
final class ShippingInspectionViewModel extends _$ShippingInspectionViewModel {
  final _effects = UiEffectIdSequence('shipping-inspection');
  int _allocationGeneration = 0;
  @override
  ShippingInspectionViewState build() {
    _allocationGeneration++;
    ref.watch(shippingFlowStoreProvider.notifier);
    ref.listen<int?>(shippingFlowStoreProvider.select((data) => data.candidate?.id), (previous, next) {
      if (previous == next || !ref.mounted) return;
      _allocationGeneration++;
      final candidate = ref.read(shippingFlowStoreProvider).candidate;
      state = ShippingInspectionViewState(quantity: candidate == null ? '' : candidate.quantity.round().toString());
    });
    final data = ref.read(shippingFlowStoreProvider);
    return ShippingInspectionViewState(
      quantity: data.candidate == null ? '' : data.candidate!.quantity.round().toString(),
    );
  }

  /// Derives visible choices from the current flow snapshot and local search.
  List<LogisticsCandidate> visibleRows() => ref
      .read(shippingFlowStoreProvider)
      .candidates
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
    await ref.read(shippingFlowStoreProvider.notifier).chooseCandidate(candidate);
  }

  /// Creates or reads the work plan without recording a result.
  Future<void> prepare() async {
    await ref.read(shippingFlowStoreProvider.notifier).prepare(upstreamOrderId: state.upstreamOrderId);
  }

  /// Reloads persisted partial progress rather than resubmitting work.
  Future<void> refresh() async {
    await ref.read(shippingFlowStoreProvider.notifier).refresh();
    if (ref.mounted) state = state.copyWith(shipmentConfirmed: false, confirmationRequired: false);
  }

  /// Creates an unnamed lot through the flow and selects the returned reference.
  Future<void> createLot() async {
    final id = await ref.read(shippingFlowStoreProvider.notifier).createLot();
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
    final accepted = await ref
        .read(shippingFlowStoreProvider.notifier)
        .submit(
          quantity: quantity,
          ownerOrgId: state.ownerOrgId!,
          lotId: state.lotId!,
          stockStatusId: state.stockStatusId!,
          sourceLocationId: state.sourceLocationId!,
          reservationId: state.reservationId,
        );
    if (ref.mounted && accepted) {
      state = state.copyWith(
        quantity: '',
        error: null,
        shipmentConfirmed: false,
        confirmationRequired: false,
        reservationId: null,
      );
    }
  }

  /// Derives reservations that still own the selected source stock dimensions.
  List<LogisticsReservation> eligibleReservations() {
    final candidate = ref.read(shippingFlowStoreProvider).candidate;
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
      final result = await ref.read(shippingFlowStoreProvider.notifier).allocations(owner);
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
    await ref.read(shippingFlowStoreProvider.notifier).reloadCandidates();
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
