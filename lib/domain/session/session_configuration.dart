import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_configuration.freezed.dart';

/// Japanese and English text supplied by the session configuration.
@freezed
abstract class LocalizedText with _$LocalizedText {
  /// Creates labels for both supported configuration languages.
  const factory LocalizedText({required String ja, required String en}) = _LocalizedText;
  const LocalizedText._();

  /// Returns Japanese for `ja` and falls back to English for other languages.
  String resolve(String languageCode) => languageCode == 'ja' ? ja : en;
}

/// User identity embedded in the loaded login-session snapshot.
@freezed
abstract class CurrentUser with _$CurrentUser {
  /// Creates the user identity carried by the session snapshot.
  const factory CurrentUser({required String userId, required String displayName}) = _CurrentUser;
}

/// Screen, route, and title contract for one independently registered workflow stage.
@freezed
abstract class WorkflowStepDefinition with _$WorkflowStepDefinition {
  /// Declares the screen and route used for this workflow stage.
  const factory WorkflowStepDefinition({
    required String stepId,
    required String screenId,
    required String routeId,
    required LocalizedText title,
  }) = _WorkflowStepDefinition;
}

/// Immutable menu entry and its ordered, independently registered workflow stages.
@freezed
abstract class WorkflowDefinition with _$WorkflowDefinition {
  /// Declares a menu workflow and its configured screens.
  const factory WorkflowDefinition({
    required String workflowId,
    required int menuOrder,
    required LocalizedText menuLabel,
    required String iconKey,
    required String rootRouteId,
    required List<WorkflowStepDefinition> steps,
  }) = _WorkflowDefinition;
}

/// Visual presentation requested by a configured route.
enum RoutePresentation {
  /// A route presented as a regular page.
  page,

  /// A route presented as a fullscreen dialog.
  fullscreenDialog,
}

/// State ownership boundary assigned to a configured route.
enum RouteScope {
  /// State belongs to the authenticated login session.
  loginSession,

  /// State belongs to the active business flow.
  businessFlow,

  /// State belongs to the individual screen.
  page,
}

/// Typed route metadata validated before the session menu is shown.
@freezed
abstract class RouteDefinition with _$RouteDefinition {
  /// Declares a route with its parent and state ownership boundary.
  const factory RouteDefinition({
    required String routeId,
    required String screenId,
    required String path,
    required RoutePresentation presentation,
    required RouteScope scope,
    String? parentRouteId,
  }) = _RouteDefinition;
}

/// Loaded menu and route graph for one login session.
@freezed
abstract class SessionConfiguration with _$SessionConfiguration {
  /// Captures the configuration version, current user, menu, and route graph.
  const factory SessionConfiguration({
    required int schemaVersion,
    required String configurationVersion,
    required CurrentUser currentUser,
    required List<WorkflowDefinition> workflows,
    required List<RouteDefinition> routes,
  }) = _SessionConfiguration;
  const SessionConfiguration._();

  /// Captures the loaded menu and route graph as one immutable login-session
  /// snapshot. Repository-owned mutable collections cannot change it later.
  SessionConfiguration immutableCopy() => SessionConfiguration(
    schemaVersion: schemaVersion,
    configurationVersion: configurationVersion,
    currentUser: currentUser,
    workflows: List.unmodifiable([
      for (final workflow in workflows) workflow.copyWith(steps: List.unmodifiable(workflow.steps)),
    ]),
    routes: List.unmodifiable(routes),
  );
}
