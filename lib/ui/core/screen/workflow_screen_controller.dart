import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

export 'package:fl_app/domain/session/business_screen_id.dart' show WorkflowScreen;

part 'workflow_screen_controller.freezed.dart';
part 'workflow_screen_controller.g.dart';

/// Screen-owned navigation output awaiting consumption by its View.
@freezed
abstract class WorkflowScreenControllerState with _$WorkflowScreenControllerState {
  /// Creates the pending navigation snapshot for a workflow screen.
  const factory WorkflowScreenControllerState({NavigationIntent? navigationIntent}) = _WorkflowScreenControllerState;
}

/// Shared screen-scoped UI state for typed workflow navigation effects.
@riverpod
final class WorkflowScreenController extends _$WorkflowScreenController {
  UiEffectIdSequence? _effectIds;

  @override
  WorkflowScreenControllerState build(WorkflowScreen screen) {
    _effectIds ??= UiEffectIdSequence(screen.name);
    return const WorkflowScreenControllerState();
  }

  /// Emits navigation to a route with the supplied path and query values.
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

  /// Emits a request to pop the current screen.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effectIds!.next()));

  /// Emits a request to replace the stack with the login-session root.
  void resetToSessionRoot() =>
      state = state.copyWith(navigationIntent: ResetToSessionRootNavigationIntent(id: _effectIds!.next()));

  /// Clears only the matching pending navigation request.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
