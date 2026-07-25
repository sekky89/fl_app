import 'package:flutter/foundation.dart';

@immutable
final class LocalizedText {
  const LocalizedText({required this.ja, required this.en});
  final String ja;
  final String en;
  String resolve(String languageCode) => languageCode == 'ja' ? ja : en;
}

@immutable
final class CurrentUser {
  const CurrentUser({required this.userId, required this.displayName});
  final String userId;
  final String displayName;
}

@immutable
final class ListStepDefinition {
  const ListStepDefinition({required this.stepId, required this.screenId, required this.routeId, required this.title});
  final String stepId;
  final String screenId;
  final String routeId;
  final LocalizedText title;
}

enum ActionTarget { singleItem, selectedItems, entireStep }

@immutable
final class WorkflowActionDefinition {
  const WorkflowActionDefinition({required this.actionId, required this.label, required this.target});
  final String actionId;
  final LocalizedText label;
  final ActionTarget target;
}

@immutable
final class WorkflowDefinition {
  const WorkflowDefinition({
    required this.workflowId,
    required this.menuOrder,
    required this.menuLabel,
    required this.iconKey,
    required this.rootRouteId,
    required this.step1,
    required this.step2,
    required this.actions,
  });
  final String workflowId;
  final int menuOrder;
  final LocalizedText menuLabel;
  final String iconKey;
  final String rootRouteId;
  final ListStepDefinition step1;
  final ListStepDefinition step2;
  final List<WorkflowActionDefinition> actions;
}

enum RoutePresentation { page, fullscreenDialog }

enum RouteScope { loginSession, businessFlow, page }

@immutable
final class RouteDefinition {
  const RouteDefinition({
    required this.routeId,
    required this.screenId,
    required this.path,
    required this.presentation,
    required this.scope,
    this.parentRouteId,
  });
  final String routeId;
  final String screenId;
  final String path;
  final String? parentRouteId;
  final RoutePresentation presentation;
  final RouteScope scope;
}

@immutable
final class SessionConfiguration {
  const SessionConfiguration({
    required this.schemaVersion,
    required this.configurationVersion,
    required this.currentUser,
    required this.workflows,
    required this.routes,
  });
  final int schemaVersion;
  final String configurationVersion;
  final CurrentUser currentUser;
  final List<WorkflowDefinition> workflows;
  final List<RouteDefinition> routes;

  /// Captures the loaded menu and route graph as one immutable login-session
  /// snapshot. Repository-owned mutable collections cannot change it later.
  SessionConfiguration immutableCopy() => SessionConfiguration(
    schemaVersion: schemaVersion,
    configurationVersion: configurationVersion,
    currentUser: currentUser,
    workflows: List.unmodifiable(
      workflows.map(
        (workflow) => WorkflowDefinition(
          workflowId: workflow.workflowId,
          menuOrder: workflow.menuOrder,
          menuLabel: workflow.menuLabel,
          iconKey: workflow.iconKey,
          rootRouteId: workflow.rootRouteId,
          step1: workflow.step1,
          step2: workflow.step2,
          actions: List.unmodifiable(workflow.actions),
        ),
      ),
    ),
    routes: List.unmodifiable(routes),
  );
}

@immutable
final class Step1Item {
  const Step1Item({required this.itemId, required this.title, required this.subtitle, required this.status});
  final String itemId;
  final String title;
  final String subtitle;
  final String status;
}

@immutable
final class Step2Item {
  const Step2Item({
    required this.itemId,
    required this.title,
    required this.subtitle,
    required this.quantity,
    required this.unit,
    required this.status,
  });
  final String itemId;
  final String title;
  final String subtitle;
  final num quantity;
  final String unit;
  final String status;
}
