import 'package:fl_app/app/providers/inventory_api_providers.dart';
import 'package:fl_app/app/providers/validation_probe_config_provider.dart';
import 'package:fl_app/app/logging/development_trace_logging.dart';
import 'package:fl_app/data/inventory/api_inventory_repository.dart';
import 'package:fl_app/data/inventory/fake_inventory_repository.dart';
import 'package:fl_app/data/inventory/fixture_inventory_dataset.dart';
import 'package:fl_app/domain/inventory/inventory_repository.dart';
import 'package:fl_app/application/inventory/use_cases/inventory_read_use_cases.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';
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
  final repository = client != null
      ? ApiInventoryRepository(
      api: client.workflows,
      workflowId: 'inventory',
      acceptLanguage: ref.watch(inventoryApiAcceptLanguageProvider),
      additionalHeaders: ref.watch(inventoryApiReadHeadersProvider),
    )
      : FakeInventoryRepository.fromDataset(FixtureInventoryDataset.forProfile(profile));
  if (!kDebugMode) return repository;
  final runtime = ref.watch(developmentTraceRuntimeProvider);
  return runtime == null ? repository : InventoryRepositoryDevelopmentTraceProxy(repository, runtime);
}

@riverpod
LoadInventoryShelvesUseCase loadInventoryShelvesUseCase(Ref ref) {
  final useCase = LoadInventoryShelvesUseCase(ref.watch(inventoryRepositoryProvider));
  if (!kDebugMode) return useCase;
  final runtime = ref.watch(developmentTraceRuntimeProvider);
  return runtime == null ? useCase : LoadInventoryShelvesUseCaseDevelopmentTraceProxy(useCase, runtime);
}

@riverpod
LoadInventoryProductsUseCase loadInventoryProductsUseCase(Ref ref) {
  final useCase = LoadInventoryProductsUseCase(ref.watch(inventoryRepositoryProvider));
  if (!kDebugMode) return useCase;
  final runtime = ref.watch(developmentTraceRuntimeProvider);
  return runtime == null ? useCase : LoadInventoryProductsUseCaseDevelopmentTraceProxy(useCase, runtime);
}
