import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/putaway/flow/putaway_flow_store.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'putaway_location_view_model.freezed.dart';
part 'putaway_location_view_model.g.dart';

/// Inputs and navigation effects scoped to the putaway location screen.
@freezed
abstract class PutawayLocationViewState with _$PutawayLocationViewState {
  /// Creates screen-local input state without copying the flow's business snapshot.
  const factory PutawayLocationViewState({
    NavigationIntent? navigationIntent,
    int? sourceLocationId,
    int? destinationLocationId,
    String? error,
  }) = _PutawayLocationViewState;
}

/// Owns local screen behavior and delegates business actions to its dedicated flow.
@riverpod
final class PutawayLocationViewModel extends _$PutawayLocationViewModel {
  final _effects = UiEffectIdSequence('putaway-location');
  @override
  PutawayLocationViewState build() {
    ref.watch(putawayFlowStoreProvider.notifier);
    final data = ref.read(putawayFlowStoreProvider);
    return PutawayLocationViewState(
      sourceLocationId: data.sourceLocationId,
      destinationLocationId: data.destinationLocationId,
    );
  }

  /// Edits this location screen's uncommitted source selection.
  void source(int? value) => state = state.copyWith(sourceLocationId: value, error: null);

  /// Edits this location screen's uncommitted destination selection.
  void destination(int? value) => state = state.copyWith(destinationLocationId: value, error: null);

  /// Commits this stage and emits navigation only after acceptance.
  Future<void> choose() async {
    if (state.sourceLocationId == null || state.destinationLocationId == null) {
      state = state.copyWith(error: 'invalid_input');
      return;
    }
    final port = ref.read(putawayFlowStoreProvider.notifier);
    final accepted = await port.chooseLocations(state.sourceLocationId!, state.destinationLocationId!);
    if (ref.mounted && accepted) {
      state = state.copyWith(
        navigationIntent: OpenRouteNavigationIntent(
          id: _effects.next(),
          routeId: port.routeForStage(PutawayStage.work),
        ),
      );
    }
  }

  /// Requests a typed back operation executed by the View.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effects.next()));

  /// Retries the current stage's read without creating a new result.
  Future<void> reload() async {
    await ref.read(putawayFlowStoreProvider.notifier).initialize();
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
