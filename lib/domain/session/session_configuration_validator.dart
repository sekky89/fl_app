import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_configuration_validator.freezed.dart';

/// Validation failures that prevent activating a session route snapshot.
enum ConfigurationIssueCode {
  /// The snapshot uses an unsupported configuration schema.
  unsupportedSchema,

  /// The menu exceeds the supported workflow count.
  tooManyWorkflows,

  /// The snapshot exceeds the supported route count.
  tooManyRoutes,

  /// A workflow menu position falls outside the supported range.
  invalidMenuOrder,

  /// Two workflows use the same identifier.
  duplicateWorkflowId,

  /// Two workflows use the same menu position.
  duplicateMenuOrder,

  /// Two routes use the same identifier.
  duplicateRouteId,

  /// Two routes use the same path.
  duplicateRoutePath,

  /// A route references a screen not implemented by the application.
  unknownScreen,

  /// A registered screen does not implement this workflow identity.
  unsupportedWorkflowId,

  /// A route references a parent absent from the snapshot.
  missingParent,

  /// Route parent relationships form a cycle.
  cyclicRoute,

  /// A workflow root references a route absent from the snapshot.
  missingWorkflowRoute,

  /// Workflow step routes do not form the required root-and-child relationship.
  invalidWorkflowSteps,

  /// A workflow route has incompatible screen, scope, presentation, or parameters.
  invalidRouteContract,

  /// A route cannot be reached from any workflow root.
  unreachableRoute,

  /// A required Japanese or English label is blank.
  missingLocale,
}

/// One invalid configuration contract and the subject that violated it.
@freezed
abstract class ConfigurationIssue with _$ConfigurationIssue {
  /// Identifies the violated contract and the offending configuration value.
  const factory ConfigurationIssue(ConfigurationIssueCode code, String subject) = _ConfigurationIssue;
}

/// Checks the loaded menu and route graph before session activation.
abstract final class SessionConfigurationValidator {
  /// Configuration schema version accepted by this application.
  static const supportedSchemaVersion = 1;

  /// Collects schema, menu, localization, and route-contract violations.
  static List<ConfigurationIssue> validate(
    SessionConfiguration configuration, {
    required Set<String> supportedScreenIds,
    Map<String, Set<String>> supportedWorkflowIdsByScreenId = const {},
  }) {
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
      if (!supportedScreenIds.contains(route.screenId)) {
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
      for (final step in [workflow.step1, workflow.step2]) {
        final supported = supportedWorkflowIdsByScreenId[step.screenId];
        if (supported != null && !supported.contains(workflow.workflowId)) {
          issues.add(ConfigurationIssue(ConfigurationIssueCode.unsupportedWorkflowId, workflow.workflowId));
          break;
        }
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
          !_hasPathParameters(step1.path, const {'workflowId'}) ||
          !_hasPathParameters(step2.path, const {'workflowId', 'step1ItemId'})) {
        issues.add(ConfigurationIssue(ConfigurationIssueCode.invalidRouteContract, workflow.workflowId));
      }
    }
    return issues;
  }

  static bool _hasPathParameters(String path, Set<String> required) {
    final parameters = RegExp(':([A-Za-z][A-Za-z0-9_]*)').allMatches(path).map((match) => match.group(1)!).toSet();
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
