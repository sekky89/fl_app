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
  };
}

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

@freezed
abstract class ResetToSessionRootNavigationIntent extends NavigationIntent
    with _$ResetToSessionRootNavigationIntent {
  const ResetToSessionRootNavigationIntent._() : super();

  const factory ResetToSessionRootNavigationIntent({required UiEffectId id}) =
      _ResetToSessionRootNavigationIntent;
}

bool _hasUniqueNames(List<RouteParameter> parameters) =>
    parameters.map((parameter) => parameter.name).toSet().length == parameters.length;
