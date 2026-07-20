import 'package:design_system/design_system.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('catalog values are non-empty and unique', () {
    final values = AutomationIds.all.map((id) => id.value).toList();

    expect(values, everyElement(isNotEmpty));
    expect(values.toSet(), hasLength(values.length));
  });

  test('catalog remains a stable automation contract', () {
    expect(
      AutomationIds.all.map((id) => id.value),
      orderedEquals(const [
        'screen.splash',
        'screen.login',
        'screen.menu',
        'screen.inventory.list',
        'screen.inventory.scan',
        'screen.inventory.edit',
        'screen.inventory.review',
        'screen.inventory.submit',
        'screen.validation-lab',
        'screen.outbox-lab',
        'login.form',
        'login.submit',
        'login.loading',
        'session.configuration_error',
        'session.configuration_error.logout',
        'menu.list',
        'menu.option',
        'menu.loading',
        'menu.error',
        'menu.validation-lab',
        'menu.outbox-lab',
        'menu.logout',
        'outbox-lab.status',
        'outbox-lab.pending-count',
        'outbox-lab.failed-count',
        'outbox-lab.synchronizing',
        'outbox-lab.failed-list',
        'outbox-lab.failed-item',
        'outbox-lab.retry',
        'outbox-lab.discard',
        'outbox-lab.loading',
        'outbox-lab.error',
        'validation-lab.data-source',
        'validation-lab.workflow-api-base-url',
        'validation-lab.data-profile',
        'validation-lab.data-summary',
        'validation-lab.send-outcome',
        'validation-lab.pending',
        'validation-lab.feedback.fixture',
        'validation-lab.feedback.run',
        'validation-lab.feedback.status',
        'validation-lab.api.base-url',
        'validation-lab.api.payload',
        'validation-lab.api.gzip',
        'validation-lab.api.delay',
        'validation-lab.api.run',
        'validation-lab.api.status',
        'inventory.list',
        'inventory.list.item',
        'inventory.flow.back',
        'inventory.scan.open',
        'inventory.scan.sheet',
        'inventory.scan.viewport',
        'inventory.scan.result',
        'inventory.scan.confirm',
        'inventory.scan.cancel',
        'inventory.scan.dismiss',
        'inventory.scan.loading',
        'inventory.scan.error',
        'inventory.edit.form',
        'inventory.edit.value',
        'inventory.edit.confirm',
        'inventory.edit.cancel',
        'inventory.edit.error',
        'inventory.review.content',
        'inventory.review.back',
        'inventory.review.submit',
        'inventory.submit.loading',
        'inventory.submit.success',
        'inventory.submit.error',
        'feedback.loading',
        'feedback.error',
        'feedback.error.retry',
        'feedback.dialog',
        'feedback.dialog.confirm',
        'feedback.dialog.cancel',
        'overlay.global',
        'overlay.global.primary',
        'overlay.global.secondary',
      ]),
    );
  });

  test('identifier instances cannot be built from runtime business values', () {
    expect(InventoryAutomationIds.listItem, isA<AutomationId>());
    expect(InventoryAutomationIds.listItem.value, 'inventory.list.item');
    expect(MenuAutomationIds.option.value, 'menu.option');
  });
}
