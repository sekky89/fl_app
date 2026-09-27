import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/ui/inventory/flow/contracts/inventory_screen_flow_contracts.dart';
import 'package:fl_app/ui/inventory/flow/inventory_screen_flow_binding.dart';
import 'package:fl_app/ui/inventory/screens/shelf_selection/inventory_shelf_selection_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('shelf screen delegates to its supplied flow port', () async {
    final port = _ShelfPort();
    final container = ProviderContainer(
      overrides: [inventoryShelfSelectionFlowPortProvider.overrideWith((ref) => port)],
    );
    addTearDown(container.dispose);
    final subscription = container.listen(inventoryShelfSelectionViewModelProvider, (_, _) {});
    addTearDown(subscription.close);

    expect(container.read(inventoryShelfSelectionViewModelProvider).phase, InventoryPhase.choosingShelf);
    await container.read(inventoryShelfSelectionViewModelProvider.notifier).loadShelves();
    await container.read(inventoryShelfSelectionViewModelProvider.notifier).selectShelf('shelf-1');
    expect(port.loadCount, 1);
    expect(port.selectedShelfId, 'shelf-1');
  });
}

final class _ShelfPort implements InventoryShelfSelectionFlowPort {
  @override
  final state = const InventoryShelfSelectionState(phase: InventoryPhase.choosingShelf, shelves: <InventoryShelf>[]);
  int loadCount = 0;
  String? selectedShelfId;

  @override
  Future<void> loadShelves() async {
    loadCount++;
  }

  @override
  Future<void> selectShelf(String shelfId) async {
    selectedShelfId = shelfId;
  }
}
