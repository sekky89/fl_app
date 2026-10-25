import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/selection/item_selection_contract.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

export 'item_selection_contract.dart' show ItemScreenKind;

part 'item_selection_view_model.freezed.dart';
part 'item_selection_view_model.g.dart';

/// Draft and effects belonging only to one mounted selection screen.
@freezed
abstract class ItemSelectionViewState with _$ItemSelectionViewState {
  /// Creates local state without copying the flow's business snapshot.
  const factory ItemSelectionViewState({@Default('') String search, NavigationIntent? navigationIntent}) =
      _ItemSelectionViewState;
}

/// Shared display and interaction behavior, independent of concrete flows.
@riverpod
final class ItemSelectionViewModel extends _$ItemSelectionViewModel {
  final _effects = UiEffectIdSequence('item-selection');
  @override
  ItemSelectionViewState build(ItemScreenKind kind) => const ItemSelectionViewState();

  /// Updates the screen-owned search draft.
  void search(String value) => state = state.copyWith(search: value);

  /// Derives visible choices from the latest flow snapshot and current draft.
  List<LogisticsCandidate> visibleRows(ItemSelectionData data) => data.candidates
      .where((row) => '${row.itemLabel} ${row.voucherNumber}'.toLowerCase().contains(state.search.toLowerCase()))
      .toList(growable: false);

  /// Commits through the supplied flow contract and emits navigation on acceptance.
  Future<void> choose(ItemSelectionActions actions, LogisticsCandidate candidate) async {
    final accepted = await actions.choose(candidate);
    if (ref.mounted && accepted) {
      state = state.copyWith(
        navigationIntent: OpenRouteNavigationIntent(id: _effects.next(), routeId: actions.nextRouteId),
      );
    }
  }

  /// Retries without resetting the search draft.
  Future<void> reload(ItemSelectionActions actions) async {
    await actions.reload();
  }

  /// Requests a typed back operation for the View to execute.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effects.next()));

  /// Consumes exactly the observed effect.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
