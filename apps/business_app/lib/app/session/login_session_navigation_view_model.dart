import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_session_navigation_view_model.g.dart';

@riverpod
final class LoginSessionNavigationViewModel extends _$LoginSessionNavigationViewModel {
  UiEffectIdSequence? _effectIds;

  @override
  NavigationIntent? build(LoginSessionId sessionId) {
    _effectIds ??= UiEffectIdSequence(sessionId.value);
    return null;
  }

  void openRoute({
    required String routeId,
    List<RouteParameter> pathParameters = const [],
    List<RouteParameter> queryParameters = const [],
  }) {
    state = OpenRouteNavigationIntent(
      id: _effectIds!.next(),
      routeId: routeId,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
    );
  }

  void consume(UiEffectId id) {
    if (state?.id == id) state = null;
  }

  void openDebugRoute(DebugNavigationTarget target) {
    state = OpenDebugRouteNavigationIntent(id: _effectIds!.next(), target: target);
  }
}
