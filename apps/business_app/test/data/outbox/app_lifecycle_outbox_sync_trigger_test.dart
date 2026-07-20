import 'package:fl_app/data/outbox/app_lifecycle_outbox_sync_trigger.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('emits whenever the application returns to foreground', (tester) async {
    final trigger = AppLifecycleOutboxSyncTrigger(binding: tester.binding);
    var wakeCount = 0;
    final subscription = trigger.events.listen((_) => wakeCount++);
    addTearDown(subscription.cancel);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();

    expect(wakeCount, 2);
  });

  testWidgets('stops observing lifecycle after cancellation', (tester) async {
    final trigger = AppLifecycleOutboxSyncTrigger(binding: tester.binding);
    var wakeCount = 0;
    final subscription = trigger.events.listen((_) => wakeCount++);
    await subscription.cancel().timeout(const Duration(seconds: 1));

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump().timeout(const Duration(seconds: 1));

    expect(wakeCount, 0);
  });
}
