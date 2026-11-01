import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/routing/app_router.dart';
import 'package:fl_app/routing/business_route_parameters.dart';
import 'package:fl_app/routing/fixed_routes.dart';
import 'package:fl_app/routing/navigation_stack_policy.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// The only widget allowed to translate a typed feature intent into router IO.
/// Invalid session data is logged and leaves the current screen untouched.
class NavigationIntentExecutor extends StatelessWidget {
  /// Creates a view-owned executor for the current session navigation intent.
  const NavigationIntentExecutor({
    required this.configuration,
    required this.intent,
    required this.onConsumed,
    required this.logger,
    required this.child,
    this.onBackResult,
    this.onChildReturned,
    super.key,
  });

  /// Validated session snapshot used to resolve business routes.
  final SessionConfiguration? configuration;

  /// Pending one-shot navigation effect, or null when no effect is pending.
  final NavigationIntent? intent;

  /// Acknowledges an effect before navigation can unmount this executor.
  final ValueChanged<UiEffectId> onConsumed;

  /// Records rejected navigation without displaying UI from the logging boundary.
  final AppLogger logger;

  /// Screen subtree whose navigation effects this widget executes.
  final Widget child;

  /// Reports whether back navigation actually popped a route.
  final ValueChanged<bool>? onBackResult;

  /// Lets the originating screen decide whether its own data needs refreshing.
  final VoidCallback? onChildReturned;

  @override
  Widget build(BuildContext context) => UiEffectListener<NavigationIntent>(
    effect: intent,
    onEffect: _execute,
    onConsumed: onConsumed,
    consumption: UiEffectConsumption.beforeHandling,
    child: child,
  );

  Future<void> _execute(BuildContext context, NavigationIntent intent) async {
    try {
      switch (intent) {
        case OpenRouteNavigationIntent():
          final activeConfiguration = configuration;
          if (activeConfiguration == null) throw StateError('No active login-session route graph.');
          final duplicateScreen = duplicateScreenId(
            configuration: activeConfiguration,
            targetRouteId: intent.routeId,
            activeRoutes: activeRouteLocations(GoRouter.of(context).routerDelegate.currentConfiguration.matches),
          );
          if (duplicateScreen != null) {
            logger.warning(
              AppLogEvent.navigationDuplicateScreenIgnored,
              context: AppLogContext(attributes: {'reason': 'duplicate_screen', 'screenId': duplicateScreen}),
            );
            return;
          }
          final location = resolveRouteLocation(
            GoRouter.of(context),
            activeConfiguration,
            intent.routeId,
            {for (final parameter in intent.pathParameters) parameter.name: parameter.value},
            queryParameters: {for (final parameter in intent.queryParameters) parameter.name: parameter.value},
          );
          validateBusinessRouteParameters(
            activeConfiguration.routes.singleWhere((route) => route.routeId == intent.routeId).screenId,
            Uri.parse(location),
            pathParameters: {for (final parameter in intent.pathParameters) parameter.name: parameter.value},
          );
          final activeRoutes = activeRouteLocations(GoRouter.of(context).routerDelegate.currentConfiguration.matches);
          if (opensDifferentBusinessFlow(
            configuration: activeConfiguration,
            targetRouteId: intent.routeId,
            activeRoutes: activeRoutes,
          )) {
            context.go(location);
          } else {
            await context.push(location);
            if (context.mounted) onChildReturned?.call();
          }
        case BackNavigationIntent():
          if (!context.canPop()) {
            logger.warning(
              AppLogEvent.navigationBackRejected,
              context: AppLogContext(attributes: {'reason': 'no_back_stack'}),
            );
            onBackResult?.call(false);
            return;
          }
          context.pop();
          onBackResult?.call(true);
        case ResetToSessionRootNavigationIntent():
          const MenuRoute().go(context);
      }
    } on Object catch (error, stackTrace) {
      if (intent is BackNavigationIntent) onBackResult?.call(false);
      logger.error(
        AppLogEvent.navigationIntentRejected,
        error,
        stackTrace,
        context: AppLogContext(attributes: {'intentType': intent.diagnosticType}),
      );
    }
  }
}
