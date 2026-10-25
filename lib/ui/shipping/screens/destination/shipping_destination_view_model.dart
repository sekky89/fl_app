import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/shipping/flow/shipping_flow_store.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shipping_destination_view_model.freezed.dart';
part 'shipping_destination_view_model.g.dart';

/// Inputs and navigation effects scoped to the shipping destination screen.
@freezed
abstract class ShippingDestinationViewState with _$ShippingDestinationViewState {
  /// Creates screen-local input state without copying the flow's business snapshot.
  const factory ShippingDestinationViewState({NavigationIntent? navigationIntent, @Default('') String search}) =
      _ShippingDestinationViewState;
}

/// Owns local screen behavior and delegates business actions to its dedicated flow.
@riverpod
final class ShippingDestinationViewModel extends _$ShippingDestinationViewModel {
  final _effects = UiEffectIdSequence('shipping-destination');
  @override
  ShippingDestinationViewState build() {
    ref.watch(shippingFlowStoreProvider.notifier);
    return const ShippingDestinationViewState();
  }

  /// Derives visible choices from the current flow snapshot and local search.
  List<LogisticsMaster> visibleRows() => ref
      .read(shippingFlowStoreProvider)
      .destinations
      .where((row) => row.label.toLowerCase().contains(state.search.toLowerCase()))
      .toList(growable: false);

  /// Filters only the visible screen list.
  void search(String value) => state = state.copyWith(search: value);

  /// Commits this stage and emits navigation only after acceptance.
  Future<void> choose(int id) async {
    final port = ref.read(shippingFlowStoreProvider.notifier);
    final accepted = await port.chooseDestination(id);
    if (ref.mounted && accepted) {
      state = state.copyWith(
        navigationIntent: OpenRouteNavigationIntent(
          id: _effects.next(),
          routeId: port.routeForStage(ShippingStage.inspection),
        ),
      );
    }
  }

  /// Requests a typed back operation executed by the View.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effects.next()));

  /// Retries the current stage's read without creating a new result.
  Future<void> reload() async {
    await ref.read(shippingFlowStoreProvider.notifier).initialize();
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
