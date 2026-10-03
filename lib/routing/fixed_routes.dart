import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/routing/hosts/login_session_host.dart';
import 'package:fl_app/routing/hosts/startup_session_host.dart';
import 'package:fl_app/ui/login/login_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

part 'fixed_routes.g.dart';

/// Typed fixed route for the startup splash screen.
@TypedGoRoute<SplashRoute>(path: '/splash', name: 'splash')
final class SplashRoute extends GoRouteData with $SplashRoute {
  /// Creates the fixed startup splash route.
  const SplashRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const StartupSessionHost();
}

/// Typed fixed route for the unauthenticated login screen.
@TypedGoRoute<LoginRoute>(path: '/login', name: 'login')
final class LoginRoute extends GoRouteData with $LoginRoute {
  /// Creates the fixed unauthenticated login route.
  const LoginRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const LoginScreen();
}

/// Typed fixed route for the session loading screen.
@TypedGoRoute<SessionLoadingRoute>(path: '/session-loading', name: 'session-loading')
final class SessionLoadingRoute extends GoRouteData with $SessionLoadingRoute {
  /// Creates the fixed session loading route.
  const SessionLoadingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const SessionLoadingScreen();
}

/// Typed fixed route for the invalid session configuration screen.
@TypedGoRoute<ConfigurationErrorRoute>(path: '/configuration-error', name: 'configuration-error')
final class ConfigurationErrorRoute extends GoRouteData with $ConfigurationErrorRoute {
  /// Creates the fixed invalid session configuration route.
  const ConfigurationErrorRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const ConfigurationErrorScreen();
}

/// Typed fixed route for the authenticated menu screen.
@TypedGoRoute<MenuRoute>(path: '/menu', name: 'menu')
final class MenuRoute extends GoRouteData with $MenuRoute {
  /// Creates the fixed authenticated menu route.
  const MenuRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const _MenuRouteHost();
}

final class _MenuRouteHost extends ConsumerWidget {
  const _MenuRouteHost();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionViewProvider);
    if (session.status != SessionStatus.ready) {
      return const SessionLoadingScreen();
    }
    return const LoginSessionHost();
  }
}
