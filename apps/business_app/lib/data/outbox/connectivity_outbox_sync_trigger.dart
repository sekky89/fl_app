import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fl_app/domain/outbox/outbox_sync_trigger.dart';

/// Wakes outbox processing when connectivity reports an online transport.
///
/// Connectivity is only a scheduling hint. The sender response remains the
/// source of truth because an available transport does not guarantee API reachability.
final class ConnectivityOutboxSyncTrigger implements OutboxSyncTrigger {
  ConnectivityOutboxSyncTrigger({Stream<List<ConnectivityResult>>? changes})
    : _changes = changes ?? Connectivity().onConnectivityChanged;

  final Stream<List<ConnectivityResult>> _changes;

  @override
  Stream<void> get events => _changes
      .map((results) => results.any((result) => result != ConnectivityResult.none))
      .distinct()
      .where((isOnline) => isOnline)
      .map((_) {});
}
