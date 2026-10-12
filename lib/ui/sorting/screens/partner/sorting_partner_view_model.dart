import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/sorting/flow/sorting_screen_flow_adapters.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sorting_partner_view_model.freezed.dart';
part 'sorting_partner_view_model.g.dart';

/// Inputs and navigation effects scoped to the sorting partner screen.
@freezed
abstract class SortingPartnerViewState with _$SortingPartnerViewState {
  /// Creates screen-local input state without copying the flow's business snapshot.
  const factory SortingPartnerViewState({NavigationIntent? navigationIntent, @Default('') String search}) =
      _SortingPartnerViewState;
}

/// Uses only the minimum partner contract supplied by its owning flow.
@riverpod
final class SortingPartnerViewModel extends _$SortingPartnerViewModel {
  final _effects = UiEffectIdSequence('sorting-partner');
  @override
  SortingPartnerViewState build() {
    ref.watch(sortingPartnerFlowProvider);
    return const SortingPartnerViewState();
  }

  /// Filters only the visible screen list.
  void search(String value) => state = state.copyWith(search: value);

  /// Commits this stage and emits navigation only after acceptance.
  Future<void> choose(int id) async {
    final port = ref.read(sortingPartnerFlowProvider);
    final accepted = await port.choose(id);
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
    await ref.read(sortingPartnerFlowProvider).reload();
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
