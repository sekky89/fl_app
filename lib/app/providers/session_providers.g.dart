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
    extends $FunctionalProvider<SessionRepository, SessionRepository, SessionRepository>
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
  $ProviderElement<SessionRepository> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  SessionRepository create(Ref ref) {
    return sessionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionRepository value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<SessionRepository>(value));
  }
}

String _$sessionRepositoryHash() => r'7c4935cfb58601834b468659443b6e2def764303';

@ProviderFor(loadSessionConfigurationUseCase)
final loadSessionConfigurationUseCaseProvider = LoadSessionConfigurationUseCaseProvider._();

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
  $ProviderElement<LoadSessionConfigurationUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LoadSessionConfigurationUseCase create(Ref ref) {
    return loadSessionConfigurationUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoadSessionConfigurationUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LoadSessionConfigurationUseCase>(value),
    );
  }
}

String _$loadSessionConfigurationUseCaseHash() => r'ed8b50902feabcd6bdbd12c1cc2962672a011282';

@ProviderFor(uuid)
final uuidProvider = UuidProvider._();

final class UuidProvider extends $FunctionalProvider<Uuid, Uuid, Uuid> with $Provider<Uuid> {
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
  $ProviderElement<Uuid> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  Uuid create(Ref ref) {
    return uuid(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Uuid value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<Uuid>(value));
  }
}

String _$uuidHash() => r'63633bd7add95a8e80ee3cd2fbccd7919f6eebc9';

@ProviderFor(splashDelay)
final splashDelayProvider = SplashDelayProvider._();

final class SplashDelayProvider extends $FunctionalProvider<Duration, Duration, Duration> with $Provider<Duration> {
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
  $ProviderElement<Duration> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  Duration create(Ref ref) {
    return splashDelay(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Duration value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<Duration>(value));
  }
}

String _$splashDelayHash() => r'89c0396e776204fe76b14d015e131640bc565a2b';

/// App-level orchestration executed immediately before a login session loads.

@ProviderFor(sessionActivation)
final sessionActivationProvider = SessionActivationProvider._();

/// App-level orchestration executed immediately before a login session loads.

final class SessionActivationProvider
    extends $FunctionalProvider<SessionActivation, SessionActivation, SessionActivation>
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
  $ProviderElement<SessionActivation> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  SessionActivation create(Ref ref) {
    return sessionActivation(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionActivation value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<SessionActivation>(value));
  }
}

String _$sessionActivationHash() => r'120ce79b0b2e3feb3659902bd25ed727e29b3207';

/// App composition cleanup that must run before login-session state is cleared.

@ProviderFor(sessionTermination)
final sessionTerminationProvider = SessionTerminationProvider._();

/// App composition cleanup that must run before login-session state is cleared.

final class SessionTerminationProvider
    extends $FunctionalProvider<SessionTermination, SessionTermination, SessionTermination>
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
  $ProviderElement<SessionTermination> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  SessionTermination create(Ref ref) {
    return sessionTermination(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionTermination value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<SessionTermination>(value));
  }
}

String _$sessionTerminationHash() => r'cc837453aa9c1e27ffa294ff9151ecef2fd96b98';

@ProviderFor(businessFlowTermination)
final businessFlowTerminationProvider = BusinessFlowTerminationProvider._();

final class BusinessFlowTerminationProvider
    extends $FunctionalProvider<BusinessFlowTermination, BusinessFlowTermination, BusinessFlowTermination>
    with $Provider<BusinessFlowTermination> {
  BusinessFlowTerminationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'businessFlowTerminationProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$businessFlowTerminationHash();

  @$internal
  @override
  $ProviderElement<BusinessFlowTermination> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  BusinessFlowTermination create(Ref ref) {
    return businessFlowTermination(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BusinessFlowTermination value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<BusinessFlowTermination>(value));
  }
}

String _$businessFlowTerminationHash() => r'61476657d370c8b05783942d8b083d8198c423e7';
