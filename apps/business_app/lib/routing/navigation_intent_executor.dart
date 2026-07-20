import 'package:fl_app/app/logging/app_logging.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/routing/app_router.dart';
import 'package:fl_app/routing/fixed_routes.dart';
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
    super.key,
  });

  final SessionConfiguration? configuration;
  final NavigationIntent? intent;
  final ValueChanged<UiEffectId> onConsumed;
  final AppLogger logger;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      UiEffectListener<NavigationIntent>(effect: intent, onEffect: _execute, onConsumed: onConsumed, child: child);

  Future<void> _execute(BuildContext context, NavigationIntent intent) async {
    try {
      switch (intent) {
        case OpenRouteNavigationIntent():
          final activeConfiguration = configuration;
          if (activeConfiguration == null) throw StateError('No active login-session route graph.');
          final location = resolveRouteLocation(
            activeConfiguration,
            intent.routeId,
            {for (final parameter in intent.pathParameters) parameter.name: parameter.value},
            queryParameters: {for (final parameter in intent.queryParameters) parameter.name: parameter.value},
          );
          await context.push(location);
        case BackNavigationIntent():
          if (!context.canPop()) {
            logger.warning('navigation.back.rejected reason=no_back_stack');
            return;
          }
          context.pop();
        case ResetToSessionRootNavigationIntent():
          const MenuRoute().go(context);
        case OpenDebugRouteNavigationIntent():
          if (!kDebugMode) {
            logger.warning('navigation.debug_route.rejected reason=release_build');
            return;
          }
          await context.push(switch (intent.target) {
            DebugNavigationTarget.validationLab => '/validation-lab',
            DebugNavigationTarget.outboxLab => '/outbox-lab',
          });
      }
    } catch (error, stackTrace) {
      logger.error('navigation.intent.rejected type=${intent.diagnosticType}', error, stackTrace);
    }
  }
}
