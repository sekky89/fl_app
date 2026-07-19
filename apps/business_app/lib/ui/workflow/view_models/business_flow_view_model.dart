import 'package:fl_app/ui/workflow/view_models/workflow_scope_ids.dart';
import 'package:fl_app/ui/workflow/view_models/workflow_scope_lifecycle.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final class BusinessFlowState {
  const BusinessFlowState({this.selectedItemId, this.isProcessing = false});

  final String? selectedItemId;
  final bool isProcessing;

  BusinessFlowState copyWith({String? selectedItemId, bool? isProcessing}) => BusinessFlowState(
    selectedItemId: selectedItemId ?? this.selectedItemId,
    isProcessing: isProcessing ?? this.isProcessing,
  );
}

final businessFlowViewModelProvider = NotifierProvider.autoDispose
    .family<BusinessFlowViewModel, BusinessFlowState, FlowInstanceId>(BusinessFlowViewModel.new);

/// State shared only while a route subtree for [flowInstanceId] is hosted.
final class BusinessFlowViewModel extends Notifier<BusinessFlowState> {
  BusinessFlowViewModel(this.flowInstanceId);

  final FlowInstanceId flowInstanceId;

  @override
  BusinessFlowState build() {
    final lifecycleObserver = ref.watch(workflowScopeLifecycleObserverProvider);
    ref.onDispose(() => lifecycleObserver.didDispose(FlowScopeDisposed(flowInstanceId)));
    return const BusinessFlowState();
  }

  void selectItem(String itemId) {
    state = state.copyWith(selectedItemId: itemId);
  }

  void setProcessing({required bool value}) {
    state = state.copyWith(isProcessing: value);
  }
}
