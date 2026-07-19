import 'package:fl_app/ui/workflow/view_models/workflow_scope_ids.dart';
import 'package:fl_app/ui/workflow/view_models/workflow_scope_lifecycle.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final class WorkflowPageState {
  WorkflowPageState({this.searchQuery = '', Set<String> selectedItemIds = const {}, this.isDirty = false})
    : selectedItemIds = Set.unmodifiable(selectedItemIds);

  final String searchQuery;
  final Set<String> selectedItemIds;
  final bool isDirty;

  WorkflowPageState copyWith({String? searchQuery, Set<String>? selectedItemIds, bool? isDirty}) => WorkflowPageState(
    searchQuery: searchQuery ?? this.searchQuery,
    selectedItemIds: selectedItemIds ?? this.selectedItemIds,
    isDirty: isDirty ?? this.isDirty,
  );
}

final workflowPageViewModelProvider = NotifierProvider.autoDispose
    .family<WorkflowPageViewModel, WorkflowPageState, PageInstanceId>(WorkflowPageViewModel.new);

/// State owned by one route page and released when its last listener leaves.
final class WorkflowPageViewModel extends Notifier<WorkflowPageState> {
  WorkflowPageViewModel(this.pageInstanceId);

  final PageInstanceId pageInstanceId;

  @override
  WorkflowPageState build() {
    final lifecycleObserver = ref.watch(workflowScopeLifecycleObserverProvider);
    ref.onDispose(() => lifecycleObserver.didDispose(PageScopeDisposed(pageInstanceId)));
    return WorkflowPageState();
  }

  void setSearchQuery(String value) {
    state = state.copyWith(searchQuery: value);
  }

  void setSelected(String itemId, {required bool selected}) {
    final next = {...state.selectedItemIds};
    selected ? next.add(itemId) : next.remove(itemId);
    state = state.copyWith(selectedItemIds: next);
  }

  void setDirty({required bool value}) {
    state = state.copyWith(isDirty: value);
  }
}
