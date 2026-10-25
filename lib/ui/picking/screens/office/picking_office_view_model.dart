import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/picking/flow/picking_flow_store.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'picking_office_view_model.freezed.dart';
part 'picking_office_view_model.g.dart';

/// Inputs and navigation effects scoped to the picking office screen.
@freezed
abstract class PickingOfficeViewState with _$PickingOfficeViewState {
  /// Creates screen-local input state without copying the flow's business snapshot.
  const factory PickingOfficeViewState({NavigationIntent? navigationIntent, @Default('') String search}) =
      _PickingOfficeViewState;
}

/// Owns local screen behavior and delegates business actions to its dedicated flow.
@riverpod
final class PickingOfficeViewModel extends _$PickingOfficeViewModel {
  final _effects = UiEffectIdSequence('picking-office');
  @override
  PickingOfficeViewState build() {
    ref.watch(pickingFlowStoreProvider.notifier);
    return const PickingOfficeViewState();
  }

  /// Derives visible choices from the current flow snapshot and local search.
  List<LogisticsMaster> visibleRows() => ref
      .read(pickingFlowStoreProvider)
      .offices
      .where((row) => row.label.toLowerCase().contains(state.search.toLowerCase()))
      .toList(growable: false);

  /// Filters only the visible screen list.
  void search(String value) => state = state.copyWith(search: value);

  /// Commits this stage and emits navigation only after acceptance.
  Future<void> choose(int id) async {
    final port = ref.read(pickingFlowStoreProvider.notifier);
    final accepted = await port.chooseOffice(id);
    if (ref.mounted && accepted) {
      state = state.copyWith(
        navigationIntent: OpenRouteNavigationIntent(
          id: _effects.next(),
          routeId: port.routeForStage(PickingStage.item),
        ),
      );
    }
  }

  /// Requests a typed back operation executed by the View.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effects.next()));

  /// Retries the current stage's read without creating a new result.
  Future<void> reload() async {
    await ref.read(pickingFlowStoreProvider.notifier).initialize();
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
