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
    r'cba0c843a9b478be5421fad908dac62dbb78ec8f';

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

@ProviderFor(authenticationService)
final authenticationServiceProvider = AuthenticationServiceFamily._();

final class AuthenticationServiceProvider
    extends
        $FunctionalProvider<
          AuthenticationService,
          AuthenticationService,
          AuthenticationService
        >
    with $Provider<AuthenticationService> {
  AuthenticationServiceProvider._({
    required AuthenticationServiceFamily super.from,
    required Auth0Configuration super.argument,
  }) : super(
         retry: null,
         name: r'authenticationServiceProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$authenticationServiceHash();

  @override
  String toString() {
    return r'authenticationServiceProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<AuthenticationService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthenticationService create(Ref ref) {
    final argument = this.argument as Auth0Configuration;
    return authenticationService(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthenticationService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthenticationService>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is AuthenticationServiceProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$authenticationServiceHash() =>
    r'eddd445fa309128baa869c9ec2f79afae203dac8';

final class AuthenticationServiceFamily extends $Family
    with $FunctionalFamilyOverride<AuthenticationService, Auth0Configuration> {
  AuthenticationServiceFamily._()
    : super(
        retry: null,
        name: r'authenticationServiceProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  AuthenticationServiceProvider call(Auth0Configuration configuration) =>
      AuthenticationServiceProvider._(argument: configuration, from: this);

  @override
  String toString() => r'authenticationServiceProvider';
}

@ProviderFor(accessTokenProvider)
final accessTokenProviderProvider = AccessTokenProviderFamily._();

final class AccessTokenProviderProvider
    extends
        $FunctionalProvider<
          AccessTokenProvider,
          AccessTokenProvider,
          AccessTokenProvider
        >
    with $Provider<AccessTokenProvider> {
  AccessTokenProviderProvider._({
    required AccessTokenProviderFamily super.from,
    required Auth0Configuration super.argument,
  }) : super(
         retry: null,
         name: r'accessTokenProviderProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$accessTokenProviderHash();

  @override
  String toString() {
    return r'accessTokenProviderProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<AccessTokenProvider> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AccessTokenProvider create(Ref ref) {
    final argument = this.argument as Auth0Configuration;
    return accessTokenProvider(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AccessTokenProvider value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AccessTokenProvider>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is AccessTokenProviderProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$accessTokenProviderHash() =>
    r'8d02b2ebd28fc937fdd0a4e3f41c317b80700a59';

final class AccessTokenProviderFamily extends $Family
    with $FunctionalFamilyOverride<AccessTokenProvider, Auth0Configuration> {
  AccessTokenProviderFamily._()
    : super(
        retry: null,
        name: r'accessTokenProviderProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  AccessTokenProviderProvider call(Auth0Configuration configuration) =>
      AccessTokenProviderProvider._(argument: configuration, from: this);

  @override
  String toString() => r'accessTokenProviderProvider';
}
