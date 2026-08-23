// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outbox_storage_recovery_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// App-scoped owner for the native outbox storage lifecycle.
///
/// A reset closes and quarantines the current storage, invalidates its handle,
/// and verifies a newly constructed handle before allowing session sync.

@ProviderFor(OutboxStorageRecoveryController)
final outboxStorageRecoveryControllerProvider =
    OutboxStorageRecoveryControllerProvider._();

/// App-scoped owner for the native outbox storage lifecycle.
///
/// A reset closes and quarantines the current storage, invalidates its handle,
/// and verifies a newly constructed handle before allowing session sync.
final class OutboxStorageRecoveryControllerProvider
    extends
        $NotifierProvider<
          OutboxStorageRecoveryController,
          OutboxStorageRecoveryState
        > {
  /// App-scoped owner for the native outbox storage lifecycle.
  ///
  /// A reset closes and quarantines the current storage, invalidates its handle,
  /// and verifies a newly constructed handle before allowing session sync.
  OutboxStorageRecoveryControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'outboxStorageRecoveryControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$outboxStorageRecoveryControllerHash();

  @$internal
  @override
  OutboxStorageRecoveryController create() => OutboxStorageRecoveryController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxStorageRecoveryState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxStorageRecoveryState>(value),
    );
  }
}

String _$outboxStorageRecoveryControllerHash() =>
    r'79a903757e1f1cca7a54b860be3e1fe40963e2b0';

/// App-scoped owner for the native outbox storage lifecycle.
///
/// A reset closes and quarantines the current storage, invalidates its handle,
/// and verifies a newly constructed handle before allowing session sync.

abstract class _$OutboxStorageRecoveryController
    extends $Notifier<OutboxStorageRecoveryState> {
  OutboxStorageRecoveryState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<OutboxStorageRecoveryState, OutboxStorageRecoveryState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                OutboxStorageRecoveryState,
                OutboxStorageRecoveryState
              >,
              OutboxStorageRecoveryState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
