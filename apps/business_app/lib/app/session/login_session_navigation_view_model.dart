import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_session_navigation_view_model.g.dart';

@riverpod
final class LoginSessionNavigationViewModel extends _$LoginSessionNavigationViewModel {
  int _effectSequence = 0;

  @override
  NavigationIntent? build(LoginSessionId sessionId) => null;

  void openRoute({
    required String routeId,
    List<RouteParameter> pathParameters = const [],
    List<RouteParameter> queryParameters = const [],
  }) {
    state = OpenRouteNavigationIntent(
      id: UiEffectId('${sessionId.value}:${++_effectSequence}'),
      routeId: routeId,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
    );
  }

  void consume(UiEffectId id) {
    if (state?.id == id) state = null;
  }

  void openDebugRoute(DebugNavigationTarget target) {
    state = OpenDebugRouteNavigationIntent(id: UiEffectId('${sessionId.value}:${++_effectSequence}'), target: target);
  }
}
