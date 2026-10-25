import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/labeling/flow/labeling_flow_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'labeling_print_view_model.freezed.dart';
part 'labeling_print_view_model.g.dart';

/// Inputs and navigation effects scoped to the labeling print screen.
@freezed
abstract class LabelingPrintViewState with _$LabelingPrintViewState {
  /// Creates screen-local input state without copying the flow's business snapshot.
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
  }) = _LabelingPrintViewState;
}

/// Owns local screen behavior and delegates business actions to its dedicated flow.
@riverpod
final class LabelingPrintViewModel extends _$LabelingPrintViewModel {
  final _effects = UiEffectIdSequence('labeling-print');
  @override
  LabelingPrintViewState build() {
    ref.watch(labelingFlowStoreProvider.notifier);
    ref.listen<int?>(labelingFlowStoreProvider.select((data) => data.candidate?.id), (previous, next) {
      if (previous == next || !ref.mounted) return;

      final candidate = ref.read(labelingFlowStoreProvider).candidate;
      state = LabelingPrintViewState(quantity: candidate == null ? '' : candidate.quantity.round().toString());
    });
    final data = ref.read(labelingFlowStoreProvider);
    return LabelingPrintViewState(quantity: data.candidate == null ? '' : data.candidate!.quantity.round().toString());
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
    await ref.read(labelingFlowStoreProvider.notifier).prepare();
  }

  /// Reloads persisted partial progress rather than resubmitting work.
  Future<void> refresh() async {
    await ref.read(labelingFlowStoreProvider.notifier).refresh();
  }

  /// Creates an unnamed lot through the flow and selects the returned reference.
  Future<void> createLot() async {
    final id = await ref.read(labelingFlowStoreProvider.notifier).createLot();
    if (ref.mounted && id != null) state = state.copyWith(lotId: id);
  }

  /// Opens a print dialog; it never confirms labeling work automatically.
  Future<void> print() async {
    if (!(ref.read(labelingFlowStoreProvider).order?.steps.any((step) => step.kind == 'labeling') ?? false)) {
      state = state.copyWith(error: 'invalid_input');
      return;
    }

    final copies = int.tryParse(state.copies.trim());
    if (copies == null || copies < 1 || copies > 100 || state.destinationOfficeId == null) {
      state = state.copyWith(error: 'invalid_input');
      return;
    }
    final opened = await ref
        .read(labelingFlowStoreProvider.notifier)
        .print(destinationOfficeId: state.destinationOfficeId!, copies: copies);
    if (ref.mounted) state = state.copyWith(printDialogOpened: opened);
  }

  /// Validates local input and confirms exactly one partial result.
  Future<void> submit() async {
    if (!(ref.read(labelingFlowStoreProvider).order?.steps.any((step) => step.kind == 'labeling') ?? false)) {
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

    final accepted = await ref
        .read(labelingFlowStoreProvider.notifier)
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
    await ref.read(labelingFlowStoreProvider.notifier).refresh();
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
