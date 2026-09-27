import 'package:fl_app/app/composition/inventory/inventory_api_providers.dart';
import 'package:fl_app/infrastructure/inventory/api_inventory_repository.dart';
import 'package:fl_app/domain/inventory/inventory_repository.dart';
import 'package:fl_app/usecase/inventory/use_cases/inventory_read_use_cases.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_repository_providers.g.dart';

@Riverpod(keepAlive: true)
InventoryRepository inventoryRepository(Ref ref) {
  final client = ref.watch(inventoryApiClientProvider);
  return ApiInventoryRepository(
    api: client.workflows,
    workflowId: 'inventory',
    acceptLanguage: ref.watch(inventoryApiAcceptLanguageProvider),
  );
}

@riverpod
LoadInventoryShelvesUseCase loadInventoryShelvesUseCase(Ref ref) =>
    LoadInventoryShelvesUseCase(ref.watch(inventoryRepositoryProvider));

@riverpod
LoadInventoryProductsUseCase loadInventoryProductsUseCase(Ref ref) =>
    LoadInventoryProductsUseCase(ref.watch(inventoryRepositoryProvider));
