import 'dart:async';

import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/routing/navigation_stack_policy.dart';
import 'package:fl_app/ui/logistics/flow/logistics_flow_store.dart';
import 'package:fl_app/ui/logistics/screens/logistics_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Builds a registered screen using typed session routes and router parameters.
typedef BusinessScreenBuilder = Widget Function(BuildContext context, GoRouterState state);

/// The single registry of business screens that can be referenced by a loaded
/// session configuration.
final Map<String, BusinessScreenBuilder> businessScreenRegistry = Map.unmodifiable({
  BusinessScreenIds.logisticsHub: (BuildContext context, GoRouterState state) =>
      LogisticsHubScreen(workflow: _logisticsWorkflow(state.pathParameters['workflowId'])),
  BusinessScreenIds.logisticsWork: (BuildContext context, GoRouterState state) => LogisticsWorkScreen(
    workflow: _logisticsWorkflow(state.pathParameters['workflowId']),
    detailId: int.parse(state.pathParameters['step1ItemId']!),
  ),
});

/// Builds a route for a validated definition, rejecting unsupported screen IDs.
GoRoute buildRegisteredBusinessRoute(RouteDefinition definition) {
  final builder = businessScreenRegistry[definition.screenId];
  if (builder == null) {
    throw StateError('Unsupported validated screen: ${definition.screenId}');
  }
  return GoRoute(path: definition.path, name: dynamicRouteName(definition.routeId), builder: builder);
}

/// Keeps the selected logistics flow alive throughout its route subtree.
Widget buildRegisteredBusinessFlowHost({required Widget child, String? workflowId}) =>
    _LogisticsBusinessFlowHost(workflow: _logisticsWorkflow(workflowId), child: child);

LogisticsWorkflow _logisticsWorkflow(String? id) {
  final workflow = LogisticsWorkflow.values.where((value) => value.name == id).firstOrNull;
  if (workflow == null) throw StateError('Unsupported logistics workflow: $id');
  return workflow;
}

/// Activates one typed flow and retains it while its execution child is pushed.
class _LogisticsBusinessFlowHost extends ConsumerStatefulWidget {
  const _LogisticsBusinessFlowHost({required this.workflow, required this.child});
  final LogisticsWorkflow workflow;
  final Widget child;
  @override
  ConsumerState<_LogisticsBusinessFlowHost> createState() => _LogisticsBusinessFlowHostState();
}

class _LogisticsBusinessFlowHostState extends ConsumerState<_LogisticsBusinessFlowHost> {
  @override
  void initState() {
    super.initState();
    _activate();
  }

  @override
  void didUpdateWidget(_LogisticsBusinessFlowHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.workflow != widget.workflow) _activate();
  }

  void _activate() {
    unawaited(
      Future<void>.microtask(() async {
        if (mounted) await ref.read(logisticsFlowStoreProvider.notifier).activate(widget.workflow);
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(logisticsFlowStoreProvider);
    return widget.child;
  }
}
