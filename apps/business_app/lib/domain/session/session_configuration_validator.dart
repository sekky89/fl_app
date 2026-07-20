import 'package:fl_app/domain/session/session_configuration.dart';

enum ConfigurationIssueCode {
  unsupportedSchema,
  tooManyWorkflows,
  tooManyRoutes,
  invalidMenuOrder,
  duplicateWorkflowId,
  duplicateMenuOrder,
  duplicateRouteId,
  duplicateRoutePath,
  unknownScreen,
  missingParent,
  cyclicRoute,
  missingWorkflowRoute,
  invalidWorkflowSteps,
  invalidRouteContract,
  unreachableRoute,
  missingLocale,
}

final class ConfigurationIssue {
  const ConfigurationIssue(this.code, this.subject);
  final ConfigurationIssueCode code;
  final String subject;
}

abstract final class SessionConfigurationValidator {
  static const supportedSchemaVersion = 1;
  static const supportedScreens = {'workflow_step1', 'workflow_step2', 'inventory_review'};

  static List<ConfigurationIssue> validate(SessionConfiguration configuration) {
    final issues = <ConfigurationIssue>[];
    if (configuration.schemaVersion != supportedSchemaVersion) {
      issues.add(ConfigurationIssue(ConfigurationIssueCode.unsupportedSchema, '${configuration.schemaVersion}'));
    }
    if (configuration.workflows.length > 8) {
      issues.add(ConfigurationIssue(ConfigurationIssueCode.tooManyWorkflows, '${configuration.workflows.length}'));
    }
    if (configuration.routes.length > 64) {
      issues.add(ConfigurationIssue(ConfigurationIssueCode.tooManyRoutes, '${configuration.routes.length}'));
    }
    _addDuplicates(
      configuration.workflows.map((value) => value.workflowId),
      ConfigurationIssueCode.duplicateWorkflowId,
      issues,
    );
    _addDuplicates(
      configuration.workflows.map((value) => '${value.menuOrder}'),
      ConfigurationIssueCode.duplicateMenuOrder,
      issues,
    );
    _addDuplicates(configuration.routes.map((value) => value.routeId), ConfigurationIssueCode.duplicateRouteId, issues);
    _addDuplicates(configuration.routes.map((value) => value.path), ConfigurationIssueCode.duplicateRoutePath, issues);

    final routesById = {for (final route in configuration.routes) route.routeId: route};
    final workflowRootIds = configuration.workflows.map((workflow) => workflow.rootRouteId).toSet();
    for (final route in configuration.routes) {
      if (!supportedScreens.contains(route.screenId)) {
        issues.add(ConfigurationIssue(ConfigurationIssueCode.unknownScreen, route.screenId));
      }
      final parentId = route.parentRouteId;
      if (parentId != null && !routesById.containsKey(parentId)) {
        issues.add(ConfigurationIssue(ConfigurationIssueCode.missingParent, parentId));
      }
      if (_containsCycle(route.routeId, routesById)) {
        issues.add(ConfigurationIssue(ConfigurationIssueCode.cyclicRoute, route.routeId));
      }
      if (!_isReachableFromWorkflowRoot(route.routeId, workflowRootIds, routesById)) {
        issues.add(ConfigurationIssue(ConfigurationIssueCode.unreachableRoute, route.routeId));
      }
    }
    for (final workflow in configuration.workflows) {
      _validateLocalizedText(workflow.menuLabel, 'workflow:${workflow.workflowId}:menuLabel', issues);
      _validateLocalizedText(workflow.step1.title, 'workflow:${workflow.workflowId}:step1:title', issues);
      _validateLocalizedText(workflow.step2.title, 'workflow:${workflow.workflowId}:step2:title', issues);
      for (final action in workflow.actions) {
        _validateLocalizedText(action.label, 'action:${action.actionId}:label', issues);
      }
      if (workflow.menuOrder < 0 || workflow.menuOrder > 7) {
        issues.add(ConfigurationIssue(ConfigurationIssueCode.invalidMenuOrder, workflow.workflowId));
      }
      final root = routesById[workflow.rootRouteId];
      if (root == null) {
        issues.add(ConfigurationIssue(ConfigurationIssueCode.missingWorkflowRoute, workflow.rootRouteId));
        continue;
      }
      final step1 = routesById[workflow.step1.routeId];
      final step2 = routesById[workflow.step2.routeId];
      if (root.routeId != step1?.routeId || step2?.parentRouteId != step1?.routeId) {
        issues.add(ConfigurationIssue(ConfigurationIssueCode.invalidWorkflowSteps, workflow.workflowId));
      }
      if (step1 == null ||
          step2 == null ||
          step1.screenId != workflow.step1.screenId ||
          step2.screenId != workflow.step2.screenId ||
          step1.parentRouteId != null ||
          step1.scope != RouteScope.businessFlow ||
          step2.scope != RouteScope.page ||
          step1.presentation != RoutePresentation.page ||
          step2.presentation != RoutePresentation.page ||
          !_hasPathParameters(step1.path, const {'workflowId', 'flowInstanceId'}) ||
          !_hasPathParameters(step2.path, const {'workflowId', 'flowInstanceId', 'step1ItemId'})) {
        issues.add(ConfigurationIssue(ConfigurationIssueCode.invalidRouteContract, workflow.workflowId));
      }
    }
    return issues;
  }

  static bool _hasPathParameters(String path, Set<String> required) {
    final parameters = RegExp(r':([A-Za-z][A-Za-z0-9_]*)').allMatches(path).map((match) => match.group(1)!).toSet();
    return parameters.containsAll(required);
  }

  static bool _containsCycle(String routeId, Map<String, RouteDefinition> routesById) {
    final visited = <String>{};
    String? current = routeId;
    while (current != null) {
      if (!visited.add(current)) return true;
      current = routesById[current]?.parentRouteId;
    }
    return false;
  }

  static bool _isReachableFromWorkflowRoot(
    String routeId,
    Set<String> workflowRootIds,
    Map<String, RouteDefinition> routesById,
  ) {
    final visited = <String>{};
    String? current = routeId;
    while (current != null && visited.add(current)) {
      if (workflowRootIds.contains(current)) return true;
      current = routesById[current]?.parentRouteId;
    }
    return false;
  }

  static void _validateLocalizedText(LocalizedText text, String subject, List<ConfigurationIssue> issues) {
    if (text.ja.trim().isEmpty) {
      issues.add(ConfigurationIssue(ConfigurationIssueCode.missingLocale, '$subject:ja'));
    }
    if (text.en.trim().isEmpty) {
      issues.add(ConfigurationIssue(ConfigurationIssueCode.missingLocale, '$subject:en'));
    }
  }

  static void _addDuplicates(Iterable<String> values, ConfigurationIssueCode code, List<ConfigurationIssue> issues) {
    final seen = <String>{};
    for (final value in values) {
      if (!seen.add(value)) issues.add(ConfigurationIssue(code, value));
    }
  }
}
