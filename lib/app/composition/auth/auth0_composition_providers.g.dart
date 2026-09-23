// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth0_composition_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Creates one app-owned authentication service for an injected environment configuration.

@ProviderFor(auth0AuthenticationService)
final auth0AuthenticationServiceProvider = Auth0AuthenticationServiceFamily._();

/// Creates one app-owned authentication service for an injected environment configuration.

final class Auth0AuthenticationServiceProvider
    extends
        $FunctionalProvider<
          Auth0AuthenticationService,
          Auth0AuthenticationService,
          Auth0AuthenticationService
        >
    with $Provider<Auth0AuthenticationService> {
  /// Creates one app-owned authentication service for an injected environment configuration.
  Auth0AuthenticationServiceProvider._({
    required Auth0AuthenticationServiceFamily super.from,
    required Auth0Configuration super.argument,
  }) : super(
         retry: null,
         name: r'auth0AuthenticationServiceProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$auth0AuthenticationServiceHash();

  @override
  String toString() {
    return r'auth0AuthenticationServiceProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<Auth0AuthenticationService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Auth0AuthenticationService create(Ref ref) {
    final argument = this.argument as Auth0Configuration;
    return auth0AuthenticationService(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Auth0AuthenticationService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Auth0AuthenticationService>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is Auth0AuthenticationServiceProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$auth0AuthenticationServiceHash() =>
    r'6274726ec31147f19c96f36c37010b7d93eac952';

/// Creates one app-owned authentication service for an injected environment configuration.

final class Auth0AuthenticationServiceFamily extends $Family
    with
        $FunctionalFamilyOverride<
          Auth0AuthenticationService,
          Auth0Configuration
        > {
  Auth0AuthenticationServiceFamily._()
    : super(
        retry: null,
        name: r'auth0AuthenticationServiceProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Creates one app-owned authentication service for an injected environment configuration.

  Auth0AuthenticationServiceProvider call(Auth0Configuration configuration) =>
      Auth0AuthenticationServiceProvider._(argument: configuration, from: this);

  @override
  String toString() => r'auth0AuthenticationServiceProvider';
}
