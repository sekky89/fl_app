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
