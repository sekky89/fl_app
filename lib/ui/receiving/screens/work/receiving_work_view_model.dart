import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/receiving/flow/receiving_flow_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'receiving_work_view_model.freezed.dart';
part 'receiving_work_view_model.g.dart';

/// Inputs and navigation effects scoped to the receiving work screen.
@freezed
abstract class ReceivingWorkViewState with _$ReceivingWorkViewState {
  /// Creates screen-local input state without copying the flow's business snapshot.
  const factory ReceivingWorkViewState({
    NavigationIntent? navigationIntent,
    @Default('') String quantity,
    int? ownerOrgId,
    int? lotId,
    int? stockStatusId,
    String? error,
    int? destinationLocationId,
    @Default(false) bool containerSorting,
  }) = _ReceivingWorkViewState;
}

/// Owns local screen behavior and delegates business actions to its dedicated flow.
@riverpod
final class ReceivingWorkViewModel extends _$ReceivingWorkViewModel {
  final _effects = UiEffectIdSequence('receiving-work');
  @override
  ReceivingWorkViewState build() {
    ref.watch(receivingFlowStoreProvider.notifier);
    ref.listen<int?>(receivingFlowStoreProvider.select((data) => data.candidate?.id), (previous, next) {
      if (previous == next || !ref.mounted) return;

      final candidate = ref.read(receivingFlowStoreProvider).candidate;
      state = ReceivingWorkViewState(quantity: candidate == null ? '' : candidate.quantity.round().toString());
    });
    final data = ref.read(receivingFlowStoreProvider);
    return ReceivingWorkViewState(quantity: data.candidate == null ? '' : data.candidate!.quantity.round().toString());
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

  /// Creates or reads the work plan without recording a result.
  Future<void> prepare() async {
    await ref.read(receivingFlowStoreProvider.notifier).prepare(containerSorting: state.containerSorting);
  }

  /// Reloads persisted partial progress rather than resubmitting work.
  Future<void> refresh() async {
    await ref.read(receivingFlowStoreProvider.notifier).refresh();
  }

  /// Creates an unnamed lot through the flow and selects the returned reference.
  Future<void> createLot() async {
    final id = await ref.read(receivingFlowStoreProvider.notifier).createLot();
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
        state.destinationLocationId == null) {
      state = state.copyWith(error: 'invalid_input');
      return;
    }

    final accepted = await ref
        .read(receivingFlowStoreProvider.notifier)
        .submit(
          quantity: quantity,
          ownerOrgId: state.ownerOrgId!,
          lotId: state.lotId!,
          stockStatusId: state.stockStatusId!,
          destinationLocationId: state.destinationLocationId!,
        );
    if (ref.mounted && accepted) state = state.copyWith(quantity: '', error: null);
  }

  /// Requests a typed back operation executed by the View.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effects.next()));

  /// Retries the current stage's read without creating a new result.
  Future<void> reload() async {
    await ref.read(receivingFlowStoreProvider.notifier).refresh();
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
