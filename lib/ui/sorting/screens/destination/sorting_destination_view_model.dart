import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/sorting/flow/sorting_flow_store.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sorting_destination_view_model.freezed.dart';
part 'sorting_destination_view_model.g.dart';

/// Inputs and navigation effects scoped to the sorting destination screen.
@freezed
abstract class SortingDestinationViewState with _$SortingDestinationViewState {
  /// Creates screen-local input state without copying the flow's business snapshot.
  const factory SortingDestinationViewState({
    NavigationIntent? navigationIntent,
    @Default('') String search,
    int? destinationOfficeId,
    @Default(false) bool containerSorting,
  }) = _SortingDestinationViewState;
}

/// Owns local screen behavior and delegates business actions to its dedicated flow.
@riverpod
final class SortingDestinationViewModel extends _$SortingDestinationViewModel {
  final _effects = UiEffectIdSequence('sorting-destination');
  @override
  SortingDestinationViewState build() {
    ref.watch(sortingFlowStoreProvider.notifier);
    final data = ref.read(sortingFlowStoreProvider);
    return SortingDestinationViewState(
      destinationOfficeId: data.destinationOfficeId,
      containerSorting: data.containerSorting,
    );
  }

  /// Filters only the visible screen list.
  void search(String value) => state = state.copyWith(search: value);

  /// Edits the destination draft before committing it to the flow.
  void destination(int? value) => state = state.copyWith(destinationOfficeId: value);

  /// Selects the labeling or container plan before its creation.
  void containerSorting({required bool value}) => state = state.copyWith(containerSorting: value);

  /// Commits this stage and emits navigation only after acceptance.
  Future<void> choose() async {
    if (state.destinationOfficeId == null) return;
    final port = ref.read(sortingFlowStoreProvider.notifier);
    final accepted = await port.chooseDestination(state.destinationOfficeId!, containerSorting: state.containerSorting);
    if (ref.mounted && accepted) {
      state = state.copyWith(
        navigationIntent: OpenRouteNavigationIntent(
          id: _effects.next(),
          routeId: port.routeForStage(SortingStage.work),
        ),
      );
    }
  }

  /// Requests a typed back operation executed by the View.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effects.next()));

  /// Retries the current stage's read without creating a new result.
  Future<void> reload() async {
    await ref.read(sortingFlowStoreProvider.notifier).initialize();
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
