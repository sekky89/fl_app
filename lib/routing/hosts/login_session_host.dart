import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/session/login_session_id.dart';
import 'package:fl_app/app/session/login_session_navigation_view_model.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/menu/menu_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Route lifecycle host for dependencies shared by one authenticated session.
class LoginSessionHost extends ConsumerWidget {
  const LoginSessionHost({required this.sessionId, super.key});

  final LoginSessionId sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final configuration = ref.watch(loginSessionConfigurationProvider(sessionId));
    final navigationProvider = loginSessionNavigationViewModelProvider(sessionId);
    final navigation = ref.watch(navigationProvider);

    return NavigationIntentExecutor(
      configuration: configuration,
      intent: navigation,
      onConsumed: ref.read(navigationProvider.notifier).consume,
      logger: ref.watch(appLoggerProvider),
      child: MenuScreen(
        configuration: configuration,
        createFlowInstanceId: () => ref.read(uuidProvider).v4(),
        onOpenRoute: ref.read(navigationProvider.notifier).openRoute,
        onLogoutRequested: (_) => ref.read(sessionControllerProvider.notifier).logout(),
      ),
    );
  }
}
