import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'navigation_intent.freezed.dart';

@freezed
abstract class RouteParameter with _$RouteParameter {
  @Assert("name != ''")
  @Assert("value != ''")
  const factory RouteParameter({required String name, required String value}) = _RouteParameter;
}

sealed class NavigationIntent implements UiEffect {
  const NavigationIntent();

  @override
  UiEffectId get id;

  String get diagnosticType => switch (this) {
    OpenRouteNavigationIntent() => 'OpenRouteNavigationIntent',
    BackNavigationIntent() => 'BackNavigationIntent',
    ResetToSessionRootNavigationIntent() => 'ResetToSessionRootNavigationIntent',
    OpenDebugRouteNavigationIntent() => 'OpenDebugRouteNavigationIntent',
  };
}

/// A typed request to open a route registered in the validated session graph.
/// Resolution into a concrete location remains a View/routing responsibility.
@freezed
abstract class OpenRouteNavigationIntent extends NavigationIntent with _$OpenRouteNavigationIntent {
  const OpenRouteNavigationIntent._() : super();

  @Assert("routeId != ''")
  @Assert('_hasUniqueNames(pathParameters)')
  @Assert('_hasUniqueNames(queryParameters)')
  factory OpenRouteNavigationIntent({
    required UiEffectId id,
    required String routeId,
    @Default([]) List<RouteParameter> pathParameters,
    @Default([]) List<RouteParameter> queryParameters,
  }) = _OpenRouteNavigationIntent;
}

@freezed
abstract class BackNavigationIntent extends NavigationIntent with _$BackNavigationIntent {
  const BackNavigationIntent._() : super();

  const factory BackNavigationIntent({required UiEffectId id}) = _BackNavigationIntent;
}

/// Returns to the login-session root after a business flow completes.
@freezed
abstract class ResetToSessionRootNavigationIntent extends NavigationIntent with _$ResetToSessionRootNavigationIntent {
  const ResetToSessionRootNavigationIntent._() : super();

  const factory ResetToSessionRootNavigationIntent({required UiEffectId id}) = _ResetToSessionRootNavigationIntent;
}

enum DebugNavigationTarget {
  validationLab(name: 'validation-lab', location: '/validation-lab'),
  outboxLab(name: 'outbox-lab', location: '/outbox-lab'),
  largeListLab(name: 'large-list-lab', location: '/large-list-lab');

  const DebugNavigationTarget({required this.name, required this.location});

  final String name;
  final String location;
}

@freezed
abstract class OpenDebugRouteNavigationIntent extends NavigationIntent with _$OpenDebugRouteNavigationIntent {
  const OpenDebugRouteNavigationIntent._() : super();

  const factory OpenDebugRouteNavigationIntent({required UiEffectId id, required DebugNavigationTarget target}) =
      _OpenDebugRouteNavigationIntent;
}

bool _hasUniqueNames(List<RouteParameter> parameters) =>
    parameters.map((parameter) => parameter.name).toSet().length == parameters.length;
