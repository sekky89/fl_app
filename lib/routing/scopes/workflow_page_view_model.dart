import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/routing/scopes/workflow_scope_lifecycle.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'workflow_page_view_model.freezed.dart';
part 'workflow_page_view_model.g.dart';

@freezed
abstract class WorkflowPageState with _$WorkflowPageState {
  const factory WorkflowPageState({
    @Default('') String searchQuery,
    @Default({}) Set<String> selectedItemIds,
    NavigationIntent? navigationIntent,
  }) = _WorkflowPageState;
}

@riverpod
final class WorkflowPageViewModel extends _$WorkflowPageViewModel {
  UiEffectIdSequence? _effectIds;

  @override
  WorkflowPageState build(PageInstanceId pageInstanceId) {
    _effectIds ??= UiEffectIdSequence('${pageInstanceId.flowInstanceId.value}:${pageInstanceId.value}');
    final lifecycleObserver = ref.watch(workflowScopeLifecycleObserverProvider);
    ref.onDispose(() => lifecycleObserver.didDispose(PageScopeDisposed(pageInstanceId)));
    return const WorkflowPageState();
  }

  void setSearchQuery(String value) => state = state.copyWith(searchQuery: value);

  void setSelected(String itemId, {required bool selected}) {
    final next = {...state.selectedItemIds};
    selected ? next.add(itemId) : next.remove(itemId);
    state = state.copyWith(selectedItemIds: next);
  }

  void openRoute({
    required String routeId,
    List<RouteParameter> pathParameters = const [],
    List<RouteParameter> queryParameters = const [],
  }) {
    state = state.copyWith(
      navigationIntent: OpenRouteNavigationIntent(
        id: _effectIds!.next(),
        routeId: routeId,
        pathParameters: pathParameters,
        queryParameters: queryParameters,
      ),
    );
  }

  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effectIds!.next()));

  void resetToSessionRoot() =>
      state = state.copyWith(navigationIntent: ResetToSessionRootNavigationIntent(id: _effectIds!.next()));

  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
