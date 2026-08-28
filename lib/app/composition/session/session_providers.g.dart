// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sessionRepository)
final sessionRepositoryProvider = SessionRepositoryProvider._();

final class SessionRepositoryProvider
    extends
        $FunctionalProvider<
          SessionRepository,
          SessionRepository,
          SessionRepository
        >
    with $Provider<SessionRepository> {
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

String _$sessionRepositoryHash() => r'1d8bebc79d9ab387408c7f4839580a3d6a3f8ef9';

@ProviderFor(loadSessionConfigurationUseCase)
final loadSessionConfigurationUseCaseProvider =
    LoadSessionConfigurationUseCaseProvider._();

final class LoadSessionConfigurationUseCaseProvider
    extends
        $FunctionalProvider<
          LoadSessionConfigurationUseCase,
          LoadSessionConfigurationUseCase,
          LoadSessionConfigurationUseCase
        >
    with $Provider<LoadSessionConfigurationUseCase> {
  LoadSessionConfigurationUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loadSessionConfigurationUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loadSessionConfigurationUseCaseHash();

  @$internal
  @override
  $ProviderElement<LoadSessionConfigurationUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LoadSessionConfigurationUseCase create(Ref ref) {
    return loadSessionConfigurationUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoadSessionConfigurationUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LoadSessionConfigurationUseCase>(
        value,
      ),
    );
  }
}

String _$loadSessionConfigurationUseCaseHash() =>
    r'ec615a9d440b02029f6e40dfca3279045c3d311b';

@ProviderFor(uuid)
final uuidProvider = UuidProvider._();

final class UuidProvider extends $FunctionalProvider<Uuid, Uuid, Uuid>
    with $Provider<Uuid> {
  UuidProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'uuidProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$uuidHash();

  @$internal
  @override
  $ProviderElement<Uuid> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Uuid create(Ref ref) {
    return uuid(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Uuid value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Uuid>(value),
    );
  }
}

String _$uuidHash() => r'63633bd7add95a8e80ee3cd2fbccd7919f6eebc9';

@ProviderFor(splashDelay)
final splashDelayProvider = SplashDelayProvider._();

final class SplashDelayProvider
    extends $FunctionalProvider<Duration, Duration, Duration>
    with $Provider<Duration> {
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

/// App-level orchestration executed immediately before a login session loads.

@ProviderFor(sessionActivation)
final sessionActivationProvider = SessionActivationProvider._();

/// App-level orchestration executed immediately before a login session loads.

final class SessionActivationProvider
    extends
        $FunctionalProvider<
          SessionActivation,
          SessionActivation,
          SessionActivation
        >
    with $Provider<SessionActivation> {
  /// App-level orchestration executed immediately before a login session loads.
  SessionActivationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionActivationProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionActivationHash();

  @$internal
  @override
  $ProviderElement<SessionActivation> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SessionActivation create(Ref ref) {
    return sessionActivation(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionActivation value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionActivation>(value),
    );
  }
}

String _$sessionActivationHash() => r'39427213e74ab5b3400c2b7cf82e535d4962aeeb';

/// App composition cleanup that must run before login-session state is cleared.

@ProviderFor(sessionTermination)
final sessionTerminationProvider = SessionTerminationProvider._();

/// App composition cleanup that must run before login-session state is cleared.

final class SessionTerminationProvider
    extends
        $FunctionalProvider<
          SessionTermination,
          SessionTermination,
          SessionTermination
        >
    with $Provider<SessionTermination> {
  /// App composition cleanup that must run before login-session state is cleared.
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
    r'2b675aec089db3a216d3798e7087c18ccdcaf7ea';
