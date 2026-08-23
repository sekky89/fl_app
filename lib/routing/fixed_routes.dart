import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/routing/hosts/login_session_host.dart';
import 'package:fl_app/routing/hosts/startup_session_host.dart';
import 'package:fl_app/ui/login/login_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

part 'fixed_routes.g.dart';

@TypedGoRoute<SplashRoute>(path: '/splash', name: 'splash')
final class SplashRoute extends GoRouteData with $SplashRoute {
  const SplashRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const StartupSessionHost();
}

@TypedGoRoute<LoginRoute>(path: '/login', name: 'login')
final class LoginRoute extends GoRouteData with $LoginRoute {
  const LoginRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const LoginScreen();
}

@TypedGoRoute<SessionLoadingRoute>(path: '/session-loading', name: 'session-loading')
final class SessionLoadingRoute extends GoRouteData with $SessionLoadingRoute {
  const SessionLoadingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const SessionLoadingScreen();
}

@TypedGoRoute<ConfigurationErrorRoute>(path: '/configuration-error', name: 'configuration-error')
final class ConfigurationErrorRoute extends GoRouteData with $ConfigurationErrorRoute {
  const ConfigurationErrorRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const ConfigurationErrorScreen();
}

@TypedGoRoute<MenuRoute>(path: '/menu', name: 'menu')
final class MenuRoute extends GoRouteData with $MenuRoute {
  const MenuRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const _MenuRouteHost();
}

final class _MenuRouteHost extends ConsumerWidget {
  const _MenuRouteHost();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    if (session.status != SessionStatus.ready || session.sessionId == null) {
      return const SessionLoadingScreen();
    }
    return LoginSessionHost(sessionId: session.sessionId!);
  }
}
