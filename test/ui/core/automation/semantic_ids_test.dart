import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('application catalog values are non-empty and unique', () {
    final values = SemanticIds.all.map((id) => id.value).toList();

    expect(values, everyElement(isNotEmpty));
    expect(values.toSet(), hasLength(values.length));
  });

  test('feature catalogs remain application-owned stable contracts', () {
    expect(ScreenSemanticIds.menu.value, 'screen.menu');
    expect(InventorySemanticIds.listItem.value, 'inventory.list.item');
    expect(OutboxLabSemanticIds.status.value, 'outbox-lab.status');
    expect(ValidationLabSemanticIds.apiStatus.value, 'validation-lab.api.status');
    expect(ScreenSemanticIds.tabbedListSearch.value, 'screen.tabbed-list-search');
  });
}
