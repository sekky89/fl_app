import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/routing/navigation_stack_policy.dart';
import 'package:fl_app/routing/scopes/workflow_page_view_model.dart';
import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/inventory/inventory_review_screen.dart';
import 'package:fl_app/ui/inventory/inventory_step1_screen.dart';
import 'package:fl_app/ui/inventory/inventory_step2_screen.dart';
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
      child: InventoryStep1Screen(workflowId: state.pathParameters['workflowId']!, flowInstanceId: flowInstanceId),
    );
  },
  BusinessScreenIds.workflowStep2: (BuildContext context, GoRouterState state) {
    final flowInstanceId = FlowInstanceId(state.pathParameters['flowInstanceId']!);
    return _PageScopeHost(
      pageInstanceId: PageInstanceId(
        flowInstanceId: flowInstanceId,
        value: 'count-${state.pathParameters['step1ItemId']!}',
      ),
      child: InventoryStep2Screen(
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
      child: InventoryReviewScreen(flowInstanceId: flowInstanceId),
    );
  },
});

Set<String> get registeredBusinessScreenIds => businessScreenRegistry.keys.toSet();

GoRoute buildRegisteredBusinessRoute(RouteDefinition definition) {
  final builder = businessScreenRegistry[definition.screenId];
  if (builder == null) {
    throw StateError('Unsupported validated screen: ${definition.screenId}');
  }
  return GoRoute(path: definition.path, name: dynamicRouteName(definition.routeId), builder: builder);
}

class _PageScopeHost extends ConsumerStatefulWidget {
  const _PageScopeHost({required this.pageInstanceId, required this.child});

  final PageInstanceId pageInstanceId;
  final Widget child;

  @override
  ConsumerState<_PageScopeHost> createState() => _PageScopeHostState();
}

class _PageScopeHostState extends ConsumerState<_PageScopeHost> {
  @override
  Widget build(BuildContext context) {
    ref.watch(workflowPageViewModelProvider(widget.pageInstanceId));
    return widget.child;
  }
}
