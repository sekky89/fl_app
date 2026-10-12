import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/picking/flow/picking_screen_flow_adapters.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'picking_partner_view_model.freezed.dart';
part 'picking_partner_view_model.g.dart';

/// Inputs and navigation effects scoped to the picking partner screen.
@freezed
abstract class PickingPartnerViewState with _$PickingPartnerViewState {
  /// Creates screen-local input state without copying the flow's business snapshot.
  const factory PickingPartnerViewState({NavigationIntent? navigationIntent, @Default('') String search}) =
      _PickingPartnerViewState;
}

/// Uses only the minimum partner contract supplied by its owning flow.
@riverpod
final class PickingPartnerViewModel extends _$PickingPartnerViewModel {
  final _effects = UiEffectIdSequence('picking-partner');
  @override
  PickingPartnerViewState build() {
    ref.watch(pickingPartnerFlowProvider);
    return const PickingPartnerViewState();
  }

  /// Filters only the visible screen list.
  void search(String value) => state = state.copyWith(search: value);

  /// Commits this stage and emits navigation only after acceptance.
  Future<void> choose(int id) async {
    final port = ref.read(pickingPartnerFlowProvider);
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
    await ref.read(pickingPartnerFlowProvider).reload();
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
