import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'navigation_intent.freezed.dart';

/// A nonempty named path or query value for typed navigation.
@freezed
abstract class RouteParameter with _$RouteParameter {
  /// Creates a nonempty name/value pair for route resolution.
  @Assert("name != ''")
  @Assert("value != ''")
  const factory RouteParameter({required String name, required String value}) = _RouteParameter;
}

/// Navigation requested by a state owner and executed by the View.
sealed class NavigationIntent implements UiEffect {
  /// Initializes the common View-executed navigation request.
  const NavigationIntent();

  @override
  UiEffectId get id;

  /// Stable intent type label for diagnostics without business parameter values.
  String get diagnosticType => switch (this) {
    OpenRouteNavigationIntent() => 'OpenRouteNavigationIntent',
    BackNavigationIntent() => 'BackNavigationIntent',
    ResetToSessionRootNavigationIntent() => 'ResetToSessionRootNavigationIntent',
  };
}

/// Requests a route from the immutable login-session route graph.
@freezed
abstract class OpenRouteNavigationIntent extends NavigationIntent with _$OpenRouteNavigationIntent {
  /// Requests a nonempty route with unique path and query parameter names.
  @Assert("routeId != ''")
  @Assert('_hasUniqueNames(pathParameters)')
  @Assert('_hasUniqueNames(queryParameters)')
  factory OpenRouteNavigationIntent({
    required UiEffectId id,
    required String routeId,
    @Default([]) List<RouteParameter> pathParameters,
    @Default([]) List<RouteParameter> queryParameters,
  }) = _OpenRouteNavigationIntent;
  const OpenRouteNavigationIntent._() : super();
}

/// Requests removal of the current route.
@freezed
abstract class BackNavigationIntent extends NavigationIntent with _$BackNavigationIntent {
  /// Requests a pop under the supplied one-shot effect identity.
  const factory BackNavigationIntent({required UiEffectId id}) = _BackNavigationIntent;
  const BackNavigationIntent._() : super();
}

/// Requests a return to the login-session root route.
@freezed
abstract class ResetToSessionRootNavigationIntent extends NavigationIntent with _$ResetToSessionRootNavigationIntent {
  /// Requests session-root navigation under the supplied one-shot effect identity.
  const factory ResetToSessionRootNavigationIntent({required UiEffectId id}) = _ResetToSessionRootNavigationIntent;
  const ResetToSessionRootNavigationIntent._() : super();
}

bool _hasUniqueNames(List<RouteParameter> parameters) =>
    parameters.map((parameter) => parameter.name).toSet().length == parameters.length;
