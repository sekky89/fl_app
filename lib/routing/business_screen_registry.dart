import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/routing/navigation_stack_policy.dart';
import 'package:fl_app/ui/core/screen/workflow_screen_controller.dart';
import 'package:fl_app/ui/inventory/flow/inventory_flow_store.dart';
import 'package:fl_app/ui/inventory/screens/counting/inventory_counting_screen.dart';
import 'package:fl_app/ui/inventory/screens/counting/inventory_counting_view_model.dart';
import 'package:fl_app/ui/inventory/screens/review/inventory_review_screen.dart';
import 'package:fl_app/ui/inventory/screens/shelf_selection/inventory_shelf_selection_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Builds a registered screen using typed session routes and router parameters.
typedef BusinessScreenBuilder = Widget Function(BuildContext context, GoRouterState state);

/// The single registry of business screens that can be referenced by a loaded
/// session configuration.
final Map<String, BusinessScreenBuilder> businessScreenRegistry = Map.unmodifiable({
  for (final screen in WorkflowScreen.values) screen.screenId: _builderFor(screen),
});

BusinessScreenBuilder _builderFor(WorkflowScreen screen) => switch (screen) {
  WorkflowScreen.shelves => (context, state) => _ScreenScopeHost(
    screen: screen,
    child: InventoryShelfSelectionScreen(workflowId: state.pathParameters['workflowId']!),
  ),
  WorkflowScreen.counting => (context, state) => _ScreenScopeHost(
    screen: screen,
    child: InventoryCountingScreen(
      workflowId: state.pathParameters['workflowId']!,
      step1ItemId: state.pathParameters['step1ItemId']!,
    ),
  ),
  WorkflowScreen.review => (context, state) => _ScreenScopeHost(screen: screen, child: const InventoryReviewScreen()),
};

/// Builds a route for a validated definition, rejecting unsupported screen IDs.
GoRoute buildRegisteredBusinessRoute(RouteDefinition definition) {
  final builder = businessScreenRegistry[definition.screenId];
  if (builder == null) {
    throw StateError('Unsupported validated screen: ${definition.screenId}');
  }
  return GoRoute(path: definition.path, name: dynamicRouteName(definition.routeId), builder: builder);
}

/// Keeps the registered Inventory business-flow state alive for the complete
/// route subtree, including pages that do not directly consume that state.
Widget buildRegisteredBusinessFlowHost({required Widget child}) => _InventoryBusinessFlowHost(child: child);

class _InventoryBusinessFlowHost extends ConsumerWidget {
  const _InventoryBusinessFlowHost({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(inventoryFlowStoreProvider);
    return child;
  }
}

class _ScreenScopeHost extends ConsumerWidget {
  const _ScreenScopeHost({required this.screen, required this.child});

  final WorkflowScreen screen;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (screen == WorkflowScreen.counting) {
      ref.watch(inventoryCountingViewModelProvider);
    } else {
      ref.watch(workflowScreenControllerProvider(screen));
    }
    return child;
  }
}
