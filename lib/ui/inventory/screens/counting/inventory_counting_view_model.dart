import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/inventory/flow/contracts/inventory_screen_flow_contracts.dart';
import 'package:fl_app/ui/inventory/flow/inventory_screen_flow_adapters.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_counting_view_model.freezed.dart';
part 'inventory_counting_view_model.g.dart';

/// A screen-owned request to confirm leaving with unsaved counts.
@freezed
abstract class ConfirmDiscardCountingEffect with _$ConfirmDiscardCountingEffect implements UiEffect {
  /// Requests a discard decision under the supplied one-shot identity.
  const factory ConfirmDiscardCountingEffect(UiEffectId id) = _ConfirmDiscardCountingEffect;
}

/// Counting-screen navigation and confirmation dialog output.
@freezed
abstract class InventoryCountingViewModelState with _$InventoryCountingViewModelState {
  /// Creates screen-owned effects without copying flow-owned count data.
  const factory InventoryCountingViewModelState({
    ConfirmDiscardCountingEffect? dialogEffect,
    NavigationIntent? navigationIntent,
  }) = _InventoryCountingViewModelState;
}

/// Owns counting-screen actions and one-shot UI effects; the flow store owns count data.
@riverpod
final class InventoryCountingViewModel extends _$InventoryCountingViewModel {
  UiEffectIdSequence? _effectIds;

  @override
  InventoryCountingViewModelState build() {
    _effectIds ??= UiEffectIdSequence('counting:dialog');
    return const InventoryCountingViewModelState();
  }

  /// Retries product loading for the selected shelf after a read failure.
  Future<void> retryProducts() => ref.read(inventoryCountingFlowPortProvider).retryProducts();

  /// Stores raw input and refreshes quantity validation for the product.
  InventoryActionResult setQuantityInput(String productId, String value) =>
      ref.read(inventoryCountingFlowPortProvider).setQuantityInput(productId, value);

  /// Enters review only when the current counts pass validation.
  InventoryActionResult beginReview() => ref.read(inventoryCountingFlowPortProvider).beginReview();

  /// Emits one confirmation dialog while another is not pending.
  void requestDiscardConfirmation() {
    if (state.dialogEffect != null) return;
    state = state.copyWith(dialogEffect: ConfirmDiscardCountingEffect(_effectIds!.next()));
  }

  /// Applies a matching dialog response and navigates back after discarding.
  void resolveDiscardConfirmation(UiEffectId id, {required bool discard}) {
    if (state.dialogEffect?.id != id) return;
    state = state.copyWith(dialogEffect: null);
    if (!discard) return;
    ref.read(inventoryCountingFlowPortProvider).discardPendingChanges();
    back();
  }

  /// Clears only the matching pending confirmation effect.
  void consumeDialog(UiEffectId id) {
    if (state.dialogEffect?.id == id) state = state.copyWith(dialogEffect: null);
  }

  /// Emits a typed navigation request for the counting screen.
  void openRoute({required String routeId, List<RouteParameter> pathParameters = const []}) {
    state = state.copyWith(
      navigationIntent: OpenRouteNavigationIntent(
        id: _effectIds!.next(),
        routeId: routeId,
        pathParameters: pathParameters,
      ),
    );
  }

  /// Returns to the previous screen after a confirmed discard.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effectIds!.next()));

  /// Clears only the matching navigation request.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
