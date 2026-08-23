import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/observability/development_trace.dart';

part 'inventory_repository.g.dart';

enum InventoryRepositoryFailureKind {
  cancelled,
  timeout,
  unauthenticated,
  forbidden,
  notFound,
  conflict,
  validation,
  rateLimited,
  serviceUnavailable,
  network,
  invalidResponse,
  unknown,
}

final class InventoryRepositoryException implements Exception {
  const InventoryRepositoryException(this.kind, {this.statusCode});

  final InventoryRepositoryFailureKind kind;
  final int? statusCode;

  @override
  String toString() => 'InventoryRepositoryException(kind: $kind, statusCode: $statusCode)';
}

/// UI- and transport-agnostic cancellation signal for inventory reads.
final class InventoryRequestCancellation {
  bool _isCancelled = false;
  final Set<void Function()> _listeners = {};

  bool get isCancelled => _isCancelled;

  void cancel() {
    if (_isCancelled) return;
    _isCancelled = true;
    for (final listener in List.of(_listeners)) {
      listener();
    }
    _listeners.clear();
  }

  void Function() addListener(void Function() listener) {
    if (_isCancelled) {
      listener();
      return () {};
    }
    _listeners.add(listener);
    return () => _listeners.remove(listener);
  }
}

@DevelopmentTrace()
abstract interface class InventoryRepository {
  Future<List<InventoryShelf>> loadShelves({InventoryRequestCancellation? cancellation});

  Future<List<InventoryProduct>> loadProducts(String shelfId, {InventoryRequestCancellation? cancellation});
}
