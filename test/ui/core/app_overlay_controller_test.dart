import 'package:fl_app/ui/core/ui/app_overlay_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('deduplicates IDs and presents queued effects by priority without preemption', () {
    final container = ProviderContainer.test();
    final controller = container.read(appOverlayControllerProvider.notifier);

    controller.enqueue(_effect('active', GlobalOverlayPriority.normal));
    controller.enqueue(_effect('queued-normal', GlobalOverlayPriority.normal));
    controller.enqueue(_effect('queued-critical', GlobalOverlayPriority.critical));
    controller.enqueue(_effect('queued-critical', GlobalOverlayPriority.critical));

    expect(container.read(appOverlayControllerProvider).active?.id, 'active');
    expect(container.read(appOverlayControllerProvider).queued.map((effect) => effect.id), [
      'queued-critical',
      'queued-normal',
    ]);

    controller.completeActive('active');
    expect(container.read(appOverlayControllerProvider).active?.id, 'queued-critical');
    controller.completeActive('queued-critical');
    expect(container.read(appOverlayControllerProvider).active?.id, 'queued-normal');
  });

  test('holds presentation in background and discards only the ending user effects', () {
    final container = ProviderContainer.test();
    final controller = container.read(appOverlayControllerProvider.notifier);
    controller.enqueue(_effect('user-a-active', GlobalOverlayPriority.normal, userId: 'user-a'));
    controller.enqueue(_effect('app-critical', GlobalOverlayPriority.critical));
    controller.enqueue(_effect('user-a-queued', GlobalOverlayPriority.high, userId: 'user-a'));
    controller.enqueue(_effect('user-b-queued', GlobalOverlayPriority.normal, userId: 'user-b'));
    controller.setForeground(false);

    expect(container.read(appOverlayControllerProvider).isForeground, isFalse);
    controller.discardForLogout('user-a');

    final state = container.read(appOverlayControllerProvider);
    expect(state.active?.id, 'app-critical');
    expect(state.queued.map((effect) => effect.id), ['user-b-queued']);
    expect(state.isForeground, isFalse);
  });
}

GlobalOverlayEffect _effect(String id, GlobalOverlayPriority priority, {String? userId}) =>
    GlobalOverlayEffect(id: id, kind: GlobalOverlayKind.serviceUnavailable, priority: priority, sessionUserId: userId);
