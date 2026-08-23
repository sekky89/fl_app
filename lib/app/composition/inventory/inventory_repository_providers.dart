import 'package:fl_app/app/composition/inventory/inventory_api_providers.dart';
import 'package:fl_app/ui/devtools/validation/view_models/validation_probe_config_provider.dart';
import 'package:fl_app/data/inventory/api_inventory_repository.dart';
import 'package:fl_app/data/inventory/fake_inventory_repository.dart';
import 'package:fl_app/data/inventory/fixture_inventory_dataset.dart';
import 'package:fl_app/domain/inventory/inventory_repository.dart';
import 'package:fl_app/usecase/inventory/use_cases/inventory_read_use_cases.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_repository_providers.g.dart';

/// Composition root for the inventory repository implementation.
///
/// The inventory ViewModel consumes only [InventoryRepository]. Fixture/API
/// selection and concrete construction stay at the application boundary.
@Riverpod(keepAlive: true)
InventoryRepository inventoryRepository(Ref ref) {
  final profile = ref.watch(validationProbeConfigControllerProvider.select((state) => state.activeDataProfile));
  final client = ref.watch(inventoryApiClientProvider);
  return client != null
      ? ApiInventoryRepository(
          api: client.workflows,
          workflowId: 'inventory',
          acceptLanguage: ref.watch(inventoryApiAcceptLanguageProvider),
          additionalHeaders: ref.watch(inventoryApiReadHeadersProvider),
        )
      : FakeInventoryRepository.fromDataset(FixtureInventoryDataset.forProfile(profile));
}

@riverpod
LoadInventoryShelvesUseCase loadInventoryShelvesUseCase(Ref ref) {
  return LoadInventoryShelvesUseCase(ref.watch(inventoryRepositoryProvider));
}

@riverpod
LoadInventoryProductsUseCase loadInventoryProductsUseCase(Ref ref) {
  return LoadInventoryProductsUseCase(ref.watch(inventoryRepositoryProvider));
}
