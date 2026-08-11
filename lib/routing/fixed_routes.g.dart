// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fixed_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $splashRoute,
  $loginRoute,
  $sessionLoadingRoute,
  $configurationErrorRoute,
  $menuRoute,
];

RouteBase get $splashRoute => GoRouteData.$route(
  path: '/splash',
  name: 'splash',
  hasOverriddenOnExit: false,
  factory: $SplashRoute._fromState,
);

mixin $SplashRoute on GoRouteData {
  static SplashRoute _fromState(GoRouterState state) => const SplashRoute();

  @override
  String get location => GoRouteData.$location('/splash');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $loginRoute => GoRouteData.$route(
  path: '/login',
  name: 'login',
  hasOverriddenOnExit: false,
  factory: $LoginRoute._fromState,
);

mixin $LoginRoute on GoRouteData {
  static LoginRoute _fromState(GoRouterState state) => const LoginRoute();

  @override
  String get location => GoRouteData.$location('/login');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $sessionLoadingRoute => GoRouteData.$route(
  path: '/session-loading',
  name: 'session-loading',
  hasOverriddenOnExit: false,
  factory: $SessionLoadingRoute._fromState,
);

mixin $SessionLoadingRoute on GoRouteData {
  static SessionLoadingRoute _fromState(GoRouterState state) =>
      const SessionLoadingRoute();

  @override
  String get location => GoRouteData.$location('/session-loading');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $configurationErrorRoute => GoRouteData.$route(
  path: '/configuration-error',
  name: 'configuration-error',
  hasOverriddenOnExit: false,
  factory: $ConfigurationErrorRoute._fromState,
);

mixin $ConfigurationErrorRoute on GoRouteData {
  static ConfigurationErrorRoute _fromState(GoRouterState state) =>
      const ConfigurationErrorRoute();

  @override
  String get location => GoRouteData.$location('/configuration-error');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $menuRoute => GoRouteData.$route(
  path: '/menu',
  name: 'menu',
  hasOverriddenOnExit: false,
  factory: $MenuRoute._fromState,
);

mixin $MenuRoute on GoRouteData {
  static MenuRoute _fromState(GoRouterState state) => const MenuRoute();

  @override
  String get location => GoRouteData.$location('/menu');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
