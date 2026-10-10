import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/ui/inventory/flow/contracts/inventory_screen_flow_contracts.dart';
import 'package:fl_app/ui/inventory/flow/inventory_screen_flow_adapters.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('shelf screen contract delegates to its supplied flow port', () async {
    final port = _ShelfPort();
    final container = ProviderContainer(
      overrides: [inventoryShelfSelectionFlowPortProvider.overrideWith((ref) => port)],
    );
    addTearDown(container.dispose);
    final subscription = container.listen(inventoryShelfSelectionFlowPortProvider, (_, _) {});
    addTearDown(subscription.close);

    expect(container.read(inventoryShelfSelectionFlowPortProvider).state.phase, InventoryPhase.choosingShelf);
    await container.read(inventoryShelfSelectionFlowPortProvider).loadShelves();
    await container.read(inventoryShelfSelectionFlowPortProvider).selectShelf('shelf-1');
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
