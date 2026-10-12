import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/labeling/flow/labeling_screen_flow_adapters.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'labeling_item_view_model.freezed.dart';
part 'labeling_item_view_model.g.dart';

/// Inputs and navigation effects scoped to the labeling item screen.
@freezed
abstract class LabelingItemViewState with _$LabelingItemViewState {
  /// Creates screen-local input state without copying the flow's business snapshot.
  const factory LabelingItemViewState({NavigationIntent? navigationIntent, @Default('') String search}) =
      _LabelingItemViewState;
}

/// Uses only the minimum item contract supplied by its owning flow.
@riverpod
final class LabelingItemViewModel extends _$LabelingItemViewModel {
  final _effects = UiEffectIdSequence('labeling-item');
  @override
  LabelingItemViewState build() {
    ref.watch(labelingItemFlowProvider);
    return const LabelingItemViewState();
  }

  /// Filters only the visible screen list.
  void search(String value) => state = state.copyWith(search: value);

  /// Commits this stage and emits navigation only after acceptance.
  Future<void> choose(LogisticsCandidate candidate) async {
    final port = ref.read(labelingItemFlowProvider);
    final accepted = await port.choose(candidate);
    if (ref.mounted && accepted) {
      state = state.copyWith(
        navigationIntent: OpenRouteNavigationIntent(id: _effects.next(), routeId: port.nextRouteId),
      );
    }
  }

  /// Requests a typed back operation executed by the View.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effects.next()));

  /// Retries the current stage's read without creating a new result.
  Future<void> reload() async {
    await ref.read(labelingItemFlowProvider).reload();
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
