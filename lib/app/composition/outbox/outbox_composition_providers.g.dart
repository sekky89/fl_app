// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outbox_composition_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(outboxRepositoryHandle)
final outboxRepositoryHandleProvider = OutboxRepositoryHandleProvider._();

final class OutboxRepositoryHandleProvider
    extends
        $FunctionalProvider<
          OutboxRepositoryHandle,
          OutboxRepositoryHandle,
          OutboxRepositoryHandle
        >
    with $Provider<OutboxRepositoryHandle> {
  OutboxRepositoryHandleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'outboxRepositoryHandleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$outboxRepositoryHandleHash();

  @$internal
  @override
  $ProviderElement<OutboxRepositoryHandle> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OutboxRepositoryHandle create(Ref ref) {
    return outboxRepositoryHandle(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxRepositoryHandle value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxRepositoryHandle>(value),
    );
  }
}

String _$outboxRepositoryHandleHash() =>
    r'f9968dbf449f37d5e0592b2ba35908a1aea9cee1';

/// Exposes the status capability of the platform-selected outbox without
/// leaking Drift into Login-session UI.

@ProviderFor(outboxStatusRepository)
final outboxStatusRepositoryProvider = OutboxStatusRepositoryProvider._();

/// Exposes the status capability of the platform-selected outbox without
/// leaking Drift into Login-session UI.

final class OutboxStatusRepositoryProvider
    extends
        $FunctionalProvider<
          OutboxStatusRepository,
          OutboxStatusRepository,
          OutboxStatusRepository
        >
    with $Provider<OutboxStatusRepository> {
  /// Exposes the status capability of the platform-selected outbox without
  /// leaking Drift into Login-session UI.
  OutboxStatusRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'outboxStatusRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$outboxStatusRepositoryHash();

  @$internal
  @override
  $ProviderElement<OutboxStatusRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OutboxStatusRepository create(Ref ref) {
    return outboxStatusRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxStatusRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxStatusRepository>(value),
    );
  }
}

String _$outboxStatusRepositoryHash() =>
    r'863086d5227c27497a00bd1fc2c792fb8b6b9582';

@ProviderFor(outboxStatusUseCases)
final outboxStatusUseCasesProvider = OutboxStatusUseCasesProvider._();

final class OutboxStatusUseCasesProvider
    extends
        $FunctionalProvider<
          OutboxStatusUseCases,
          OutboxStatusUseCases,
          OutboxStatusUseCases
        >
    with $Provider<OutboxStatusUseCases> {
  OutboxStatusUseCasesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'outboxStatusUseCasesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$outboxStatusUseCasesHash();

  @$internal
  @override
  $ProviderElement<OutboxStatusUseCases> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OutboxStatusUseCases create(Ref ref) {
    return outboxStatusUseCases(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxStatusUseCases value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxStatusUseCases>(value),
    );
  }
}

String _$outboxStatusUseCasesHash() =>
    r'b8523f731111852bf9345c34c74ca7414abe7ab7';

@ProviderFor(outboxSessionSyncResourceRegistry)
final outboxSessionSyncResourceRegistryProvider =
    OutboxSessionSyncResourceRegistryProvider._();

final class OutboxSessionSyncResourceRegistryProvider
    extends
        $FunctionalProvider<
          OutboxSessionSyncResourceRegistry,
          OutboxSessionSyncResourceRegistry,
          OutboxSessionSyncResourceRegistry
        >
    with $Provider<OutboxSessionSyncResourceRegistry> {
  OutboxSessionSyncResourceRegistryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'outboxSessionSyncResourceRegistryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$outboxSessionSyncResourceRegistryHash();

  @$internal
  @override
  $ProviderElement<OutboxSessionSyncResourceRegistry> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OutboxSessionSyncResourceRegistry create(Ref ref) {
    return outboxSessionSyncResourceRegistry(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxSessionSyncResourceRegistry value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxSessionSyncResourceRegistry>(
        value,
      ),
    );
  }
}

String _$outboxSessionSyncResourceRegistryHash() =>
    r'9394d4d831b364ad8c25b5dcec546007d0a95d91';

/// Owns the external synchronization resource for one authenticated session.

@ProviderFor(outboxSessionSyncService)
final outboxSessionSyncServiceProvider = OutboxSessionSyncServiceFamily._();

/// Owns the external synchronization resource for one authenticated session.

final class OutboxSessionSyncServiceProvider
    extends
        $FunctionalProvider<
          OutboxSessionSyncService,
          OutboxSessionSyncService,
          OutboxSessionSyncService
        >
    with $Provider<OutboxSessionSyncService> {
  /// Owns the external synchronization resource for one authenticated session.
  OutboxSessionSyncServiceProvider._({
    required OutboxSessionSyncServiceFamily super.from,
    required LoginSessionOutboxSyncId super.argument,
  }) : super(
         retry: null,
         name: r'outboxSessionSyncServiceProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$outboxSessionSyncServiceHash();

  @override
  String toString() {
    return r'outboxSessionSyncServiceProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<OutboxSessionSyncService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OutboxSessionSyncService create(Ref ref) {
    final argument = this.argument as LoginSessionOutboxSyncId;
    return outboxSessionSyncService(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxSessionSyncService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxSessionSyncService>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is OutboxSessionSyncServiceProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$outboxSessionSyncServiceHash() =>
    r'7f3b7be127f22e165b82591d4ba46a5e814829e3';

/// Owns the external synchronization resource for one authenticated session.

final class OutboxSessionSyncServiceFamily extends $Family
    with
        $FunctionalFamilyOverride<
          OutboxSessionSyncService,
          LoginSessionOutboxSyncId
        > {
  OutboxSessionSyncServiceFamily._()
    : super(
        retry: null,
        name: r'outboxSessionSyncServiceProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns the external synchronization resource for one authenticated session.

  OutboxSessionSyncServiceProvider call(LoginSessionOutboxSyncId id) =>
      OutboxSessionSyncServiceProvider._(argument: id, from: this);

  @override
  String toString() => r'outboxSessionSyncServiceProvider';
}

@ProviderFor(outboxSessionSyncDisposer)
final outboxSessionSyncDisposerProvider = OutboxSessionSyncDisposerProvider._();

final class OutboxSessionSyncDisposerProvider
    extends
        $FunctionalProvider<
          OutboxSessionSyncDisposer,
          OutboxSessionSyncDisposer,
          OutboxSessionSyncDisposer
        >
    with $Provider<OutboxSessionSyncDisposer> {
  OutboxSessionSyncDisposerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'outboxSessionSyncDisposerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$outboxSessionSyncDisposerHash();

  @$internal
  @override
  $ProviderElement<OutboxSessionSyncDisposer> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OutboxSessionSyncDisposer create(Ref ref) {
    return outboxSessionSyncDisposer(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxSessionSyncDisposer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxSessionSyncDisposer>(value),
    );
  }
}

String _$outboxSessionSyncDisposerHash() =>
    r'33449a770b95572ec37afcdd9694c0d3cbc77110';

@ProviderFor(outboxSender)
final outboxSenderProvider = OutboxSenderProvider._();

final class OutboxSenderProvider
    extends $FunctionalProvider<OutboxSender, OutboxSender, OutboxSender>
    with $Provider<OutboxSender> {
  OutboxSenderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'outboxSenderProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$outboxSenderHash();

  @$internal
  @override
  $ProviderElement<OutboxSender> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OutboxSender create(Ref ref) {
    return outboxSender(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxSender value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxSender>(value),
    );
  }
}

String _$outboxSenderHash() => r'a5e17304d347a025999b25a6275a9d560d8eb3f4';

@ProviderFor(outboxRetryPolicies)
final outboxRetryPoliciesProvider = OutboxRetryPoliciesProvider._();

final class OutboxRetryPoliciesProvider
    extends
        $FunctionalProvider<
          OutboxRetryPolicyRegistry,
          OutboxRetryPolicyRegistry,
          OutboxRetryPolicyRegistry
        >
    with $Provider<OutboxRetryPolicyRegistry> {
  OutboxRetryPoliciesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'outboxRetryPoliciesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$outboxRetryPoliciesHash();

  @$internal
  @override
  $ProviderElement<OutboxRetryPolicyRegistry> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OutboxRetryPolicyRegistry create(Ref ref) {
    return outboxRetryPolicies(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxRetryPolicyRegistry value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxRetryPolicyRegistry>(value),
    );
  }
}

String _$outboxRetryPoliciesHash() =>
    r'e1c80f7a63963d3c575a9f771c275d412c702b86';
