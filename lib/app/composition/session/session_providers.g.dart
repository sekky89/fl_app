// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Supplies a repository for the authenticated configuration.

@ProviderFor(sessionRepository)
final sessionRepositoryProvider = SessionRepositoryFamily._();

/// Supplies a repository for the authenticated configuration.

final class SessionRepositoryProvider
    extends
        $FunctionalProvider<
          SessionRepository,
          SessionRepository,
          SessionRepository
        >
    with $Provider<SessionRepository> {
  /// Supplies a repository for the authenticated configuration.
  SessionRepositoryProvider._({
    required SessionRepositoryFamily super.from,
    required AppConfig super.argument,
  }) : super(
         retry: null,
         name: r'sessionRepositoryProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sessionRepositoryHash();

  @override
  String toString() {
    return r'sessionRepositoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<SessionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SessionRepository create(Ref ref) {
    final argument = this.argument as AppConfig;
    return sessionRepository(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionRepository>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is SessionRepositoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sessionRepositoryHash() => r'5f8efb2bb2f301ae5ba881cd7131d3db18c69803';

/// Supplies a repository for the authenticated configuration.

final class SessionRepositoryFamily extends $Family
    with $FunctionalFamilyOverride<SessionRepository, AppConfig> {
  SessionRepositoryFamily._()
    : super(
        retry: null,
        name: r'sessionRepositoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Supplies a repository for the authenticated configuration.

  SessionRepositoryProvider call(AppConfig configuration) =>
      SessionRepositoryProvider._(argument: configuration, from: this);

  @override
  String toString() => r'sessionRepositoryProvider';
}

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
