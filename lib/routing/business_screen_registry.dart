import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/routing/navigation_stack_policy.dart';
import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/core/page/workflow_page_controller.dart';
import 'package:fl_app/ui/inventory/pages/review/inventory_review_page.dart';
import 'package:fl_app/ui/inventory/pages/shelf_selection/inventory_shelf_selection_page.dart';
import 'package:fl_app/ui/inventory/pages/counting/inventory_counting_page.dart';
import 'package:fl_app/ui/inventory/flow/inventory_flow_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

typedef BusinessScreenBuilder = Widget Function(BuildContext context, GoRouterState state);

/// The single registry of business screens that can be referenced by a loaded
/// session configuration.
final Map<String, BusinessScreenBuilder> businessScreenRegistry = Map.unmodifiable({
  BusinessScreenIds.workflowStep1: (BuildContext context, GoRouterState state) {
    final flowInstanceId = FlowInstanceId(state.pathParameters['flowInstanceId']!);
    return _PageScopeHost(
      pageInstanceId: PageInstanceId(flowInstanceId: flowInstanceId, value: 'shelf-list'),
      child: InventoryShelfSelectionPage(
        workflowId: state.pathParameters['workflowId']!,
        flowInstanceId: flowInstanceId,
      ),
    );
  },
  BusinessScreenIds.workflowStep2: (BuildContext context, GoRouterState state) {
    final flowInstanceId = FlowInstanceId(state.pathParameters['flowInstanceId']!);
    return _PageScopeHost(
      pageInstanceId: PageInstanceId(
        flowInstanceId: flowInstanceId,
        value: 'count-${state.pathParameters['step1ItemId']!}',
      ),
      child: InventoryCountingPage(
        workflowId: state.pathParameters['workflowId']!,
        flowInstanceId: flowInstanceId,
        step1ItemId: state.pathParameters['step1ItemId']!,
      ),
    );
  },
  BusinessScreenIds.inventoryReview: (BuildContext context, GoRouterState state) {
    final flowInstanceId = FlowInstanceId(state.pathParameters['flowInstanceId']!);
    return _PageScopeHost(
      pageInstanceId: PageInstanceId(flowInstanceId: flowInstanceId, value: 'review'),
      child: InventoryReviewPage(flowInstanceId: flowInstanceId),
    );
  },
});

GoRoute buildRegisteredBusinessRoute(RouteDefinition definition) {
  final builder = businessScreenRegistry[definition.screenId];
  if (builder == null) {
    throw StateError('Unsupported validated screen: ${definition.screenId}');
  }
  return GoRoute(path: definition.path, name: dynamicRouteName(definition.routeId), builder: builder);
}

/// Keeps the registered Inventory business-flow state alive for the complete
/// route subtree, including pages that do not directly consume that state.
Widget buildRegisteredBusinessFlowHost({required FlowInstanceId flowInstanceId, required Widget child}) =>
    _InventoryBusinessFlowHost(flowInstanceId: flowInstanceId, child: child);

class _InventoryBusinessFlowHost extends ConsumerWidget {
  const _InventoryBusinessFlowHost({required this.flowInstanceId, required this.child});

  final FlowInstanceId flowInstanceId;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(inventoryFlowViewModelProvider(flowInstanceId));
    return child;
  }
}

class _PageScopeHost extends ConsumerWidget {
  const _PageScopeHost({required this.pageInstanceId, required this.child});

  final PageInstanceId pageInstanceId;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(workflowPageControllerProvider(pageInstanceId));
    return child;
  }
}
