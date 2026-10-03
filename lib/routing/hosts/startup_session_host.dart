import 'dart:async';

import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/ui/splash/splash_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Route lifecycle host that starts bootstrap while Splash is mounted.
class StartupSessionHost extends ConsumerStatefulWidget {
  /// Creates a splash host that starts bootstrap on mounting.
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
  Widget build(BuildContext context) => const SplashScreen();
}
