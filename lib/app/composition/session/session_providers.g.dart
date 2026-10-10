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
