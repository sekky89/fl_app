import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fl_app/data/outbox/connectivity_outbox_sync_trigger.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('emits once for each offline to online transition', () async {
    final changes = StreamController<List<ConnectivityResult>>();
    addTearDown(changes.close);
    final trigger = ConnectivityOutboxSyncTrigger(changes: changes.stream);
    var wakeCount = 0;
    final subscription = trigger.events.listen((_) => wakeCount++);
    addTearDown(subscription.cancel);

    changes.add(const [ConnectivityResult.none]);
    changes.add(const [ConnectivityResult.wifi]);
    changes.add(const [ConnectivityResult.wifi, ConnectivityResult.vpn]);
    changes.add(const [ConnectivityResult.none]);
    changes.add(const [ConnectivityResult.mobile]);
    await pumpEventQueue();

    expect(wakeCount, 2);
  });

  test('does not treat an empty or offline result as online', () async {
    final changes = StreamController<List<ConnectivityResult>>();
    addTearDown(changes.close);
    final trigger = ConnectivityOutboxSyncTrigger(changes: changes.stream);
    var wakeCount = 0;
    final subscription = trigger.events.listen((_) => wakeCount++);
    addTearDown(subscription.cancel);

    changes.add(const []);
    changes.add(const [ConnectivityResult.none]);
    await pumpEventQueue();

    expect(wakeCount, 0);
  });
}
