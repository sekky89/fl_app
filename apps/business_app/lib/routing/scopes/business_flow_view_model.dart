import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/routing/scopes/workflow_scope_lifecycle.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'business_flow_view_model.freezed.dart';
part 'business_flow_view_model.g.dart';

@freezed
abstract class BusinessFlowState with _$BusinessFlowState {
  const factory BusinessFlowState({String? selectedItemId, @Default(false) bool isProcessing}) = _BusinessFlowState;
}

@riverpod
final class BusinessFlowViewModel extends _$BusinessFlowViewModel {
  @override
  BusinessFlowState build(FlowInstanceId flowInstanceId) {
    final lifecycleObserver = ref.watch(workflowScopeLifecycleObserverProvider);
    ref.onDispose(() => lifecycleObserver.didDispose(FlowScopeDisposed(flowInstanceId)));
    return const BusinessFlowState();
  }

  void selectItem(String itemId) => state = state.copyWith(selectedItemId: itemId);
  void setProcessing({required bool value}) => state = state.copyWith(isProcessing: value);
}
