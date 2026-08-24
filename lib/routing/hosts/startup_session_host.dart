import 'dart:async';

import 'package:fl_app/app/outbox/outbox_storage_recovery_controller.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/startup/startup_controller.dart';
import 'package:fl_app/ui/outbox/pages/storage_recovery/outbox_storage_recovery_page.dart';
import 'package:fl_app/ui/splash/splash_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Route lifecycle host that starts bootstrap while Splash is mounted.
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
  Widget build(BuildContext context) {
    final startupState = ref.watch(startupControllerProvider);
    final recoveryState = ref.watch(outboxStorageRecoveryControllerProvider);
    if (_isOutboxFailure(startupState.failure) && recoveryState.phase != OutboxStorageRecoveryPhase.healthy) {
      return OutboxStorageRecoveryPage(
        state: recoveryState,
        onRetry: ref.read(sessionControllerProvider.notifier).retryBootstrap,
        onResetConfirmed: () async {
          final recovered = await ref
              .read(outboxStorageRecoveryControllerProvider.notifier)
              .resetAfterDataLossConfirmation();
          if (recovered) {
            await ref.read(sessionControllerProvider.notifier).retryBootstrap();
          }
        },
      );
    }
    return const SplashScreen();
  }
}

bool _isOutboxFailure(StartupFailure? failure) =>
    failure?.kind == StartupFailureKind.outboxCorrupt || failure?.kind == StartupFailureKind.outboxUnavailable;
