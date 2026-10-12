import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/labeling/flow/labeling_screen_flow_adapters.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'labeling_partner_view_model.freezed.dart';
part 'labeling_partner_view_model.g.dart';

/// Inputs and navigation effects scoped to the labeling partner screen.
@freezed
abstract class LabelingPartnerViewState with _$LabelingPartnerViewState {
  /// Creates screen-local input state without copying the flow's business snapshot.
  const factory LabelingPartnerViewState({NavigationIntent? navigationIntent, @Default('') String search}) =
      _LabelingPartnerViewState;
}

/// Uses only the minimum partner contract supplied by its owning flow.
@riverpod
final class LabelingPartnerViewModel extends _$LabelingPartnerViewModel {
  final _effects = UiEffectIdSequence('labeling-partner');
  @override
  LabelingPartnerViewState build() {
    ref.watch(labelingPartnerFlowProvider);
    return const LabelingPartnerViewState();
  }

  /// Filters only the visible screen list.
  void search(String value) => state = state.copyWith(search: value);

  /// Commits this stage and emits navigation only after acceptance.
  Future<void> choose(int id) async {
    final port = ref.read(labelingPartnerFlowProvider);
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
    await ref.read(labelingPartnerFlowProvider).reload();
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
