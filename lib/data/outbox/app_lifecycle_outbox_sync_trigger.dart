import 'dart:async';

import 'package:fl_app/domain/outbox/outbox_sync_trigger.dart';
import 'package:flutter/widgets.dart';

/// Wakes the session outbox whenever the application returns to foreground.
///
/// Like connectivity notifications, this is only a scheduling hint. Actual
/// reachability is decided by the HTTP result handled by the sender.
final class AppLifecycleOutboxSyncTrigger extends WidgetsBindingObserver implements OutboxSyncTrigger {
  AppLifecycleOutboxSyncTrigger({WidgetsBinding? binding}) : _binding = binding ?? WidgetsBinding.instance {
    _controller = StreamController<void>.broadcast(
      sync: true,
      onListen: () => _binding.addObserver(this),
      onCancel: () => _binding.removeObserver(this),
    );
  }

  final WidgetsBinding _binding;
  late final StreamController<void> _controller;

  @override
  Stream<void> get events => _controller.stream;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _controller.hasListener) _controller.add(null);
  }
}
