import 'package:fl_app/domain/outbox/outbox_repository.dart';

typedef OutboxRepositoryDisposer = Future<void> Function();

/// Owns an outbox repository and its platform-specific storage resources.
final class OutboxRepositoryHandle {
  factory OutboxRepositoryHandle({required OutboxRepository repository, required OutboxRepositoryDisposer dispose}) =>
      OutboxRepositoryHandle._(repository, dispose);

  OutboxRepositoryHandle._(this.repository, this._dispose);

  final OutboxRepository repository;
  final OutboxRepositoryDisposer _dispose;
  Future<void>? _disposeFuture;

  /// Releases the database or in-memory store. Concurrent calls share the
  /// same completion so a session teardown can safely be idempotent.
  Future<void> dispose() => _disposeFuture ??= _dispose();
}
