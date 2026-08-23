import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_configuration.freezed.dart';

@freezed
abstract class LocalizedText with _$LocalizedText {
  const LocalizedText._();

  const factory LocalizedText({required String ja, required String en}) = _LocalizedText;

  String resolve(String languageCode) => languageCode == 'ja' ? ja : en;
}

@freezed
abstract class CurrentUser with _$CurrentUser {
  const factory CurrentUser({required String userId, required String displayName}) = _CurrentUser;
}

@freezed
abstract class ListStepDefinition with _$ListStepDefinition {
  const factory ListStepDefinition({
    required String stepId,
    required String screenId,
    required String routeId,
    required LocalizedText title,
  }) = _ListStepDefinition;
}

enum ActionTarget { singleItem, selectedItems, entireStep }

@freezed
abstract class WorkflowActionDefinition with _$WorkflowActionDefinition {
  const factory WorkflowActionDefinition({
    required String actionId,
    required LocalizedText label,
    required ActionTarget target,
  }) = _WorkflowActionDefinition;
}

@freezed
abstract class WorkflowDefinition with _$WorkflowDefinition {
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

enum RoutePresentation { page, fullscreenDialog }

enum RouteScope { loginSession, businessFlow, page }

@freezed
abstract class RouteDefinition with _$RouteDefinition {
  const factory RouteDefinition({
    required String routeId,
    required String screenId,
    required String path,
    required RoutePresentation presentation,
    required RouteScope scope,
    String? parentRouteId,
  }) = _RouteDefinition;
}

@freezed
abstract class SessionConfiguration with _$SessionConfiguration {
  const SessionConfiguration._();

  const factory SessionConfiguration({
    required int schemaVersion,
    required String configurationVersion,
    required CurrentUser currentUser,
    required List<WorkflowDefinition> workflows,
    required List<RouteDefinition> routes,
  }) = _SessionConfiguration;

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

@freezed
abstract class Step1Item with _$Step1Item {
  const factory Step1Item({
    required String itemId,
    required String title,
    required String subtitle,
    required String status,
  }) = _Step1Item;
}

@freezed
abstract class Step2Item with _$Step2Item {
  const factory Step2Item({
    required String itemId,
    required String title,
    required String subtitle,
    required num quantity,
    required String unit,
    required String status,
  }) = _Step2Item;
}
