// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Supplies session snapshots through a stateless repository boundary.

@ProviderFor(sessionRepository)
final sessionRepositoryProvider = SessionRepositoryProvider._();

/// Supplies session snapshots through a stateless repository boundary.

final class SessionRepositoryProvider
    extends
        $FunctionalProvider<
          SessionRepository,
          SessionRepository,
          SessionRepository
        >
    with $Provider<SessionRepository> {
  /// Supplies session snapshots through a stateless repository boundary.
  SessionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionRepositoryHash();

  @$internal
  @override
  $ProviderElement<SessionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SessionRepository create(Ref ref) {
    return sessionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionRepository>(value),
    );
  }
}

String _$sessionRepositoryHash() => r'7c4935cfb58601834b468659443b6e2def764303';

/// Supplies a repository for the authenticated configuration.

@ProviderFor(sessionRepositoryResolver)
final sessionRepositoryResolverProvider = SessionRepositoryResolverProvider._();

/// Supplies a repository for the authenticated configuration.

final class SessionRepositoryResolverProvider
    extends
        $FunctionalProvider<
          SessionRepositoryResolver,
          SessionRepositoryResolver,
          SessionRepositoryResolver
        >
    with $Provider<SessionRepositoryResolver> {
  /// Supplies a repository for the authenticated configuration.
  SessionRepositoryResolverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionRepositoryResolverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionRepositoryResolverHash();

  @$internal
  @override
  $ProviderElement<SessionRepositoryResolver> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SessionRepositoryResolver create(Ref ref) {
    return sessionRepositoryResolver(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionRepositoryResolver value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionRepositoryResolver>(value),
    );
  }
}

String _$sessionRepositoryResolverHash() =>
    r'1435aee515760089b7bf62a0f869d2b898d0fa37';

/// Minimum initial splash delay, overridable by deterministic tests.

@ProviderFor(splashDelay)
final splashDelayProvider = SplashDelayProvider._();

/// Minimum initial splash delay, overridable by deterministic tests.

final class SplashDelayProvider
    extends $FunctionalProvider<Duration, Duration, Duration>
    with $Provider<Duration> {
  /// Minimum initial splash delay, overridable by deterministic tests.
  SplashDelayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'splashDelayProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$splashDelayHash();

  @$internal
  @override
  $ProviderElement<Duration> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Duration create(Ref ref) {
    return splashDelay(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Duration value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Duration>(value),
    );
  }
}

String _$splashDelayHash() => r'89c0396e776204fe76b14d015e131640bc565a2b';

/// Clears app-owned UI feedback before ending the login session.

@ProviderFor(sessionTermination)
final sessionTerminationProvider = SessionTerminationProvider._();

/// Clears app-owned UI feedback before ending the login session.

final class SessionTerminationProvider
    extends
        $FunctionalProvider<
          SessionTermination,
          SessionTermination,
          SessionTermination
        >
    with $Provider<SessionTermination> {
  /// Clears app-owned UI feedback before ending the login session.
  SessionTerminationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionTerminationProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionTerminationHash();

  @$internal
  @override
  $ProviderElement<SessionTermination> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SessionTermination create(Ref ref) {
    return sessionTermination(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionTermination value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionTermination>(value),
    );
  }
}

String _$sessionTerminationHash() =>
    r'38f4dcd6962a8ee20e20869b0f6d72627da322e4';
