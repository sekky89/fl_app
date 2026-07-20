import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('application catalog values are non-empty and unique', () {
    final values = AutomationIds.all.map((id) => id.value).toList();

    expect(values, everyElement(isNotEmpty));
    expect(values.toSet(), hasLength(values.length));
  });

  test('feature catalogs remain application-owned stable contracts', () {
    expect(ScreenAutomationIds.menu.value, 'screen.menu');
    expect(InventoryAutomationIds.listItem.value, 'inventory.list.item');
    expect(OutboxLabAutomationIds.status.value, 'outbox-lab.status');
    expect(ValidationLabAutomationIds.apiStatus.value, 'validation-lab.api.status');
  });
}
