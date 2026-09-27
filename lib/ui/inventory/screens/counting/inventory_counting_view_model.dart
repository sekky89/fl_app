import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/core/screen/workflow_screen_controller.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/inventory/flow/contracts/inventory_screen_flow_contracts.dart';
import 'package:fl_app/ui/inventory/flow/inventory_screen_flow_binding.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_counting_view_model.freezed.dart';
part 'inventory_counting_view_model.g.dart';

/// A screen-owned request to confirm leaving with unsaved counts.
final class ConfirmDiscardCountingEffect implements UiEffect {
  const ConfirmDiscardCountingEffect(this.id);

  @override
  final UiEffectId id;
}

@freezed
abstract class InventoryCountingViewModelState with _$InventoryCountingViewModelState {
  const factory InventoryCountingViewModelState({
    required InventoryCountingState counting,
    ConfirmDiscardCountingEffect? dialogEffect,
  }) = _InventoryCountingViewModelState;
}

/// Owns counting-screen actions and one-shot UI effects; the flow store owns count data.
@riverpod
final class InventoryCountingViewModel extends _$InventoryCountingViewModel {
  UiEffectIdSequence? _effectIds;

  @override
  InventoryCountingViewModelState build(ScreenInstanceId screenInstanceId) {
    _effectIds ??= UiEffectIdSequence('${screenInstanceId.flowInstanceId.value}:${screenInstanceId.value}:dialog');
    final flowPort = inventoryCountingFlowPortProvider(screenInstanceId.flowInstanceId);
    ref.listen(flowPort, (_, next) {
      state = state.copyWith(counting: next.state);
    });
    return InventoryCountingViewModelState(counting: ref.read(flowPort).state);
  }

  InventoryActionResult setQuantityInput(String productId, String value) =>
      ref.read(inventoryCountingFlowPortProvider(screenInstanceId.flowInstanceId)).setQuantityInput(productId, value);

  InventoryActionResult beginReview() =>
      ref.read(inventoryCountingFlowPortProvider(screenInstanceId.flowInstanceId)).beginReview();

  void requestDiscardConfirmation() {
    if (state.dialogEffect != null) return;
    state = state.copyWith(dialogEffect: ConfirmDiscardCountingEffect(_effectIds!.next()));
  }

  void resolveDiscardConfirmation(UiEffectId id, {required bool discard}) {
    if (state.dialogEffect?.id != id) return;
    state = state.copyWith(dialogEffect: null);
    if (!discard) return;
    ref.read(inventoryCountingFlowPortProvider(screenInstanceId.flowInstanceId)).discardPendingChanges();
    ref.read(workflowScreenControllerProvider(screenInstanceId).notifier).back();
  }

  void consumeDialog(UiEffectId id) {
    if (state.dialogEffect?.id == id) state = state.copyWith(dialogEffect: null);
  }
}
