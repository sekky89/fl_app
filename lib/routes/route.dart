import 'package:fl_app/core/logging/app_logging.dart';
import 'package:fl_app/screens/home.dart';
import 'package:fl_app/screens/todo.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'route.g.dart';

@riverpod
GoRouter router(Ref ref) {
  final navigatorObservers = ref.watch(navigatorObserversProvider);
  return GoRouter(
    initialLocation: "/home",
    debugLogDiagnostics: true,
    observers: navigatorObservers,
    routes: $appRoutes,
  );
}

@TypedStatefulShellRoute<MainRouteShellData>(
  branches: [
    TypedStatefulShellBranch(routes: [TypedGoRoute<HomeScreenData>(path: "/home")]),
    TypedStatefulShellBranch(routes: [TypedGoRoute<TodoScreenData>(path: "/todos")]),
  ],
)
class MainRouteShellData extends StatefulShellRouteData {
  const MainRouteShellData();

  @override
  Widget builder(context, state, navigationShell) {
    return NavigationContainer(navigationShell: navigationShell);
  }
}

class HomeScreenData extends GoRouteData with $HomeScreenData {
  const HomeScreenData();

  @override
  Widget build(context, state) => const HomeScreen();
}

class TodoScreenData extends GoRouteData with $TodoScreenData {
  const TodoScreenData();

  @override
  Widget build(context, state) => const TodoScreen();
}

class NavigationContainer extends StatelessWidget {
  const NavigationContainer({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;
  void goBranch(int index) {
    navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.list), label: 'Todos'),
          NavigationDestination(icon: Icon(Icons.document_scanner), label: 'Blog'),
        ],
        onDestinationSelected: goBranch,
      ),
    );
  }
}
