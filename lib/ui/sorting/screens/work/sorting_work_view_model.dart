import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/sorting/flow/sorting_flow_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sorting_work_view_model.freezed.dart';
part 'sorting_work_view_model.g.dart';

/// Inputs and navigation effects scoped to the sorting work screen.
@freezed
abstract class SortingWorkViewState with _$SortingWorkViewState {
  /// Creates screen-local input state without copying the flow's business snapshot.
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
  }) = _SortingWorkViewState;
}

/// Owns local screen behavior and delegates business actions to its dedicated flow.
@riverpod
final class SortingWorkViewModel extends _$SortingWorkViewModel {
  final _effects = UiEffectIdSequence('sorting-work');
  @override
  SortingWorkViewState build() {
    ref.watch(sortingFlowStoreProvider.notifier);
    ref.listen<int?>(sortingFlowStoreProvider.select((data) => data.candidate?.id), (previous, next) {
      if (previous == next || !ref.mounted) return;

      final candidate = ref.read(sortingFlowStoreProvider).candidate;
      state = SortingWorkViewState(quantity: candidate == null ? '' : candidate.quantity.round().toString());
    });
    final data = ref.read(sortingFlowStoreProvider);
    return SortingWorkViewState(quantity: data.candidate == null ? '' : data.candidate!.quantity.round().toString());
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
    await ref.read(sortingFlowStoreProvider.notifier).prepare();
  }

  /// Reloads persisted partial progress rather than resubmitting work.
  Future<void> refresh() async {
    await ref.read(sortingFlowStoreProvider.notifier).refresh();
  }

  /// Creates an unnamed lot through the flow and selects the returned reference.
  Future<void> createLot() async {
    final id = await ref.read(sortingFlowStoreProvider.notifier).createLot();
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

    final accepted = await ref
        .read(sortingFlowStoreProvider.notifier)
        .submit(
          quantity: quantity,
          ownerOrgId: state.ownerOrgId!,
          lotId: state.lotId!,
          stockStatusId: state.stockStatusId!,
          sourceLocationId: state.sourceLocationId!,
          destinationLocationId: state.destinationLocationId!,
          containerCode: state.containerCode.trim().isEmpty ? null : state.containerCode.trim(),
        );
    if (ref.mounted && accepted) state = state.copyWith(quantity: '', error: null);
  }

  /// Requests a typed back operation executed by the View.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effects.next()));

  /// Retries the current stage's read without creating a new result.
  Future<void> reload() async {
    await ref.read(sortingFlowStoreProvider.notifier).refresh();
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
