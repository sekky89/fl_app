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

/// Screen, route, and title contract for one workflow list step.
@freezed
abstract class ListStepDefinition with _$ListStepDefinition {
  /// Declares the screen and route used for this list step.
  const factory ListStepDefinition({
    required String stepId,
    required String screenId,
    required String routeId,
    required LocalizedText title,
  }) = _ListStepDefinition;
}

/// Selection scope to which a configured workflow action applies.
enum ActionTarget {
  /// The action applies to one item.
  singleItem,

  /// The action applies to the selected items.
  selectedItems,

  /// The action applies to every item in the step.
  entireStep,
}

/// Action identifier, localized label, and target selection contract.
@freezed
abstract class WorkflowActionDefinition with _$WorkflowActionDefinition {
  /// Declares an action and its target-selection semantics.
  const factory WorkflowActionDefinition({
    required String actionId,
    required LocalizedText label,
    required ActionTarget target,
  }) = _WorkflowActionDefinition;
}

/// Immutable menu entry and the configured two-step business workflow.
@freezed
abstract class WorkflowDefinition with _$WorkflowDefinition {
  /// Declares a menu workflow, its list steps, and available actions.
  const factory WorkflowDefinition({
    required String workflowId,
    required int menuOrder,
    required LocalizedText menuLabel,
    required String iconKey,
    required String rootRouteId,
    required ListStepDefinition step1,
    required ListStepDefinition step2,
    required List<WorkflowActionDefinition> actions,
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
    workflows: List.unmodifiable(
      workflows.map((workflow) => workflow.copyWith(actions: List.unmodifiable(workflow.actions))),
    ),
    routes: List.unmodifiable(routes),
  );
}

/// Display data for one item in the first workflow list.
@freezed
abstract class Step1Item with _$Step1Item {
  /// Creates display metadata for a first-step item.
  const factory Step1Item({
    required String itemId,
    required String title,
    required String subtitle,
    required String status,
  }) = _Step1Item;
}

/// Display and quantity data for one item in the second workflow list.
@freezed
abstract class Step2Item with _$Step2Item {
  /// Creates display and quantity metadata for a second-step item.
  const factory Step2Item({
    required String itemId,
    required String title,
    required String subtitle,
    required num quantity,
    required String unit,
    required String status,
  }) = _Step2Item;
}
