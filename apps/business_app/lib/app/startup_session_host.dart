import 'dart:async';

import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/ui/splash/splash_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Starts bootstrap while the generated fixed Splash route is mounted.
class StartupSessionHost extends ConsumerStatefulWidget {
  const StartupSessionHost({super.key});

  @override
  ConsumerState<StartupSessionHost> createState() => _StartupSessionHostState();
}

class _StartupSessionHostState extends ConsumerState<StartupSessionHost> {
  @override
  void initState() {
    super.initState();
    unawaited(Future<void>.microtask(ref.read(sessionControllerProvider.notifier).bootstrap));
  }

  @override
  Widget build(BuildContext context) => const SplashScreen();
}
