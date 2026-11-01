import 'dart:async';

import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/ui/login/login_screen.dart';
import 'package:fl_app/ui/startup/startup_failure_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Route lifecycle host that starts bootstrap while loading is mounted.
class StartupSessionHost extends ConsumerStatefulWidget {
  /// Creates a loading host that starts bootstrap on mounting.
  const StartupSessionHost({super.key});

  @override
  ConsumerState<StartupSessionHost> createState() => _StartupSessionHostState();
}

class _StartupSessionHostState extends ConsumerState<StartupSessionHost> {
  @override
  void initState() {
    super.initState();
    unawaited(Future<void>.microtask(ref.read(bootstrapStoreProvider.notifier).bootstrap));
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionViewProvider);
    return switch (session) {
      SessionBootstrap(failure: final failure?) => StartupFailureScreen(failure: failure),
      SessionBootstrap(failure: null) ||
      SessionUnauthenticated() ||
      SessionLoading() ||
      SessionReady() ||
      SessionLoadError() => const SessionLoadingScreen(),
    };
  }
}
