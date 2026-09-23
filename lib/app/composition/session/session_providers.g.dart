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

String _$sessionRepositoryHash() => r'7c4935cfb58601834b468659443b6e2def764303';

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
    r'ed8b50902feabcd6bdbd12c1cc2962672a011282';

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
