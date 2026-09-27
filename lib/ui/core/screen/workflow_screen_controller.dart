import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'workflow_screen_controller.freezed.dart';
part 'workflow_screen_controller.g.dart';

@freezed
abstract class WorkflowScreenControllerState with _$WorkflowScreenControllerState {
  const factory WorkflowScreenControllerState({NavigationIntent? navigationIntent}) = _WorkflowScreenControllerState;
}

/// Shared screen-scoped UI state for typed workflow navigation effects.
@riverpod
final class WorkflowScreenController extends _$WorkflowScreenController {
  UiEffectIdSequence? _effectIds;

  @override
  WorkflowScreenControllerState build(ScreenInstanceId screenInstanceId) {
    _effectIds ??= UiEffectIdSequence('${screenInstanceId.flowInstanceId.value}:${screenInstanceId.value}');
    return const WorkflowScreenControllerState();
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
