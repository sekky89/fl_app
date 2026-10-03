import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_session_navigation_view_model.g.dart';

/// Owns pending menu navigation effects for one mounted login session.
@riverpod
final class LoginSessionNavigationViewModel extends _$LoginSessionNavigationViewModel {
  UiEffectIdSequence? _effectIds;

  @override
  NavigationIntent? build() {
    _effectIds ??= UiEffectIdSequence('login-session');
    return null;
  }

  /// Emits an intent for a route in the validated session snapshot.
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

  /// Clears the pending intent only when its effect ID matches [id].
  void consume(UiEffectId id) {
    if (state?.id == id) state = null;
  }
}
