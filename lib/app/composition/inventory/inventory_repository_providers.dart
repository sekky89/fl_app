import 'package:fl_app/domain/inventory/inventory_repository.dart';
import 'package:fl_app/infrastructure/inventory/api_inventory_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_repository_providers.g.dart';

/// Composes inventory reads while the replacement API is pending.
@Riverpod(keepAlive: true)
InventoryRepository inventoryRepository(Ref ref) => const ApiInventoryRepository();
