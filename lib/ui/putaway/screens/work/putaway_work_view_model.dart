import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/putaway/flow/putaway_screen_flow_adapters.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'putaway_work_view_model.freezed.dart';
part 'putaway_work_view_model.g.dart';

/// Inputs and navigation effects scoped to the putaway work screen.
@freezed
abstract class PutawayWorkViewState with _$PutawayWorkViewState {
  /// Creates screen-local input state without copying the flow's business snapshot.
  const factory PutawayWorkViewState({
    NavigationIntent? navigationIntent,
    @Default('') String quantity,
    int? ownerOrgId,
    int? lotId,
    int? stockStatusId,
    String? error,
  }) = _PutawayWorkViewState;
}

/// Uses only the minimum work contract supplied by its owning flow.
@riverpod
final class PutawayWorkViewModel extends _$PutawayWorkViewModel {
  final _effects = UiEffectIdSequence('putaway-work');
  @override
  PutawayWorkViewState build() {
    ref.watch(putawayWorkFlowProvider);
    ref.listen<int?>(putawayWorkDataProvider.select((data) => data.candidate?.id), (previous, next) {
      if (previous == next || !ref.mounted) return;

      final candidate = ref.read(putawayWorkDataProvider).candidate;
      state = PutawayWorkViewState(quantity: candidate == null ? '' : candidate.quantity.round().toString());
    });
    final data = ref.read(putawayWorkDataProvider);
    return PutawayWorkViewState(quantity: data.candidate == null ? '' : data.candidate!.quantity.round().toString());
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

  /// Creates or reads the work plan without recording a result.
  Future<void> prepare() async {
    await ref.read(putawayWorkFlowProvider).prepare();
  }

  /// Reloads persisted partial progress rather than resubmitting work.
  Future<void> refresh() async {
    await ref.read(putawayWorkFlowProvider).refresh();
  }

  /// Creates an unnamed lot through the flow and selects the returned reference.
  Future<void> createLot() async {
    final id = await ref.read(putawayWorkFlowProvider).createLot();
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
        state.stockStatusId == null) {
      state = state.copyWith(error: 'invalid_input');
      return;
    }

    final accepted = await ref
        .read(putawayWorkFlowProvider)
        .submit(
          quantity: quantity,
          ownerOrgId: state.ownerOrgId!,
          lotId: state.lotId!,
          stockStatusId: state.stockStatusId!,
        );
    if (ref.mounted && accepted) state = state.copyWith(quantity: '', error: null);
  }

  /// Requests a typed back operation executed by the View.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effects.next()));

  /// Retries the current stage's read without creating a new result.
  Future<void> reload() async {
    await ref.read(putawayWorkFlowProvider).reload();
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
