import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/routing/app_router.dart';
import 'package:fl_app/routing/fixed_routes.dart';
import 'package:fl_app/routing/navigation_stack_policy.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

/// The only widget allowed to translate a typed feature intent into router IO.
/// Invalid session data is logged and leaves the current screen untouched.
class NavigationIntentExecutor extends StatelessWidget {
  const NavigationIntentExecutor({
    required this.configuration,
    required this.intent,
    required this.onConsumed,
    required this.logger,
    required this.child,
    this.onBackResult,
    super.key,
  });

  final SessionConfiguration? configuration;
  final NavigationIntent? intent;
  final ValueChanged<UiEffectId> onConsumed;
  final AppLogger logger;
  final Widget child;
  final ValueChanged<bool>? onBackResult;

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
            targetPathParameters: {for (final parameter in intent.pathParameters) parameter.name: parameter.value},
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
          await context.push(location);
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
        case OpenDebugRouteNavigationIntent():
          if (!kDebugMode) {
            logger.warning(
              AppLogEvent.navigationDebugRouteRejected,
              context: AppLogContext(attributes: {'reason': 'release_build'}),
            );
            return;
          }
          await context.push(intent.target.location);
      }
    } catch (error, stackTrace) {
      if (intent is BackNavigationIntent) onBackResult?.call(false);
      final flowId = intent is OpenRouteNavigationIntent
          ? intent.pathParameters.where((value) => value.name == 'flowInstanceId').firstOrNull?.value
          : null;
      logger.error(
        AppLogEvent.navigationIntentRejected,
        error,
        stackTrace,
        context: AppLogContext(
          flowId: flowId == null ? null : LogFlowId(flowId),
          attributes: {'intentType': intent.diagnosticType},
        ),
      );
    }
  }
}
