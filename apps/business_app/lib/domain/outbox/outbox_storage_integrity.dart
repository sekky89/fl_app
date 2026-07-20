enum OutboxStorageIntegrityFailure { corrupt, unavailable }

/// Indicates that durable outbox storage could not be proven safe to use.
final class OutboxStorageIntegrityException implements Exception {
  const OutboxStorageIntegrityException(this.failure);

  final OutboxStorageIntegrityFailure failure;

  @override
  String toString() => 'OutboxStorageIntegrityException($failure)';
}
