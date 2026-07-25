import 'package:fl_app/domain/outbox/outbox_repository.dart';

typedef OutboxRepositoryDisposer = Future<void> Function();
typedef OutboxIntegrityVerifier = Future<void> Function();
typedef OutboxCorruptStorageReset = Future<void> Function({required bool dataLossConfirmed});

/// Owns an outbox repository and its platform-specific storage resources.
final class OutboxRepositoryHandle {
  factory OutboxRepositoryHandle({
    required OutboxRepository repository,
    required OutboxRepositoryDisposer dispose,
    OutboxIntegrityVerifier? verifyIntegrity,
    OutboxCorruptStorageReset? resetCorruptStorage,
  }) => OutboxRepositoryHandle._(repository, dispose, verifyIntegrity, resetCorruptStorage);

  OutboxRepositoryHandle._(this.repository, this._dispose, this._verifyIntegrity, this._resetCorruptStorage);

  final OutboxRepository repository;
  final OutboxRepositoryDisposer _dispose;
  final OutboxIntegrityVerifier? _verifyIntegrity;
  final OutboxCorruptStorageReset? _resetCorruptStorage;
  Future<void>? _disposeFuture;

  /// Releases the database or in-memory store. Concurrent calls share the
  /// same completion so a session teardown can safely be idempotent.
  Future<void> dispose() => _disposeFuture ??= _dispose();

  /// Fails when persistent storage cannot be proven safe to use.
  ///
  /// In-memory implementations have no persistent file and complete without
  /// performing a check.
  Future<void> verifyIntegrity() => _verifyIntegrity?.call() ?? Future<void>.value();

  /// Quarantines damaged native storage after the user confirms data loss.
  ///
  /// The current handle is closed by this operation and must be replaced. Web
  /// and other non-persistent implementations do not support storage reset.
  Future<void> resetCorruptStorage({required bool dataLossConfirmed}) {
    final reset = _resetCorruptStorage;
    if (reset == null) throw UnsupportedError('Corrupt outbox storage reset is unavailable on this platform');
    return reset(dataLossConfirmed: dataLossConfirmed);
  }
}
