import 'package:fl_app/domain/inventory/inventory_models.dart';

/// Inventory read failures independent of transport-specific exceptions.
enum InventoryRepositoryFailureKind {
  /// The operation was cancelled before completion.
  cancelled,

  /// The operation exceeded its deadline.
  timeout,

  /// The read requires a usable authenticated session.
  unauthenticated,

  /// The authenticated user lacks permission for this operation.
  forbidden,

  /// The requested resource is no longer available.
  notFound,

  /// The operation conflicts with current server state.
  conflict,

  /// The server rejected the submitted inputs.
  validation,

  /// The server temporarily limited request frequency.
  rateLimited,

  /// The remote service is temporarily unavailable.
  serviceUnavailable,

  /// The operation failed because network access was unavailable.
  network,

  /// The response violates the expected read contract.
  invalidResponse,

  /// The failure could not be classified more precisely.
  unknown,
}

/// Normalized inventory read failure with optional HTTP status.
final class InventoryRepositoryException implements Exception {
  /// Captures the typed failure and its available diagnostic details.
  const InventoryRepositoryException(this.kind, {this.statusCode});

  /// Typed failure category consumed by the owning application state.
  final InventoryRepositoryFailureKind kind;

  /// HTTP status when a server response is available.
  final int? statusCode;

  @override
  String toString() => 'InventoryRepositoryException(kind: $kind, statusCode: $statusCode)';
}

/// UI- and transport-agnostic cancellation signal for inventory reads.
final class InventoryRequestCancellation {
  bool _isCancelled = false;
  final Set<void Function()> _listeners = {};

  /// Whether the caller has already cancelled this operation.
  bool get isCancelled => _isCancelled;

  /// Cancels once and notifies currently registered listeners.
  void cancel() {
    if (_isCancelled) return;
    _isCancelled = true;
    for (final listener in List.of(_listeners)) {
      listener();
    }
    _listeners.clear();
  }

  /// Registers a callback, invoking it immediately when already cancelled.
  /// Returns a function that detaches the registration.
  void Function() addListener(void Function() listener) {
    if (_isCancelled) {
      listener();
      return () {};
    }
    _listeners.add(listener);
    return () => _listeners.remove(listener);
  }
}

/// Stateless boundary for reading shelves and their products.
abstract interface class InventoryRepository {
  /// Loads available shelves, observing caller cancellation when supplied.
  Future<List<InventoryShelf>> loadShelves({InventoryRequestCancellation? cancellation});

  /// Loads products belonging to a shelf, observing caller cancellation when supplied.
  Future<List<InventoryProduct>> loadProducts(String shelfId, {InventoryRequestCancellation? cancellation});
}
