// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'startup_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Safe local default for widget tests and development hosts. Application
/// bootstrap overrides this with the flavor-aware platform loader.

@ProviderFor(startupConfigurationLoader)
final startupConfigurationLoaderProvider =
    StartupConfigurationLoaderProvider._();

/// Safe local default for widget tests and development hosts. Application
/// bootstrap overrides this with the flavor-aware platform loader.

final class StartupConfigurationLoaderProvider
    extends
        $FunctionalProvider<
          StartupConfigurationLoader,
          StartupConfigurationLoader,
          StartupConfigurationLoader
        >
    with $Provider<StartupConfigurationLoader> {
  /// Safe local default for widget tests and development hosts. Application
  /// bootstrap overrides this with the flavor-aware platform loader.
  StartupConfigurationLoaderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'startupConfigurationLoaderProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$startupConfigurationLoaderHash();

  @$internal
  @override
  $ProviderElement<StartupConfigurationLoader> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  StartupConfigurationLoader create(Ref ref) {
    return startupConfigurationLoader(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StartupConfigurationLoader value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StartupConfigurationLoader>(value),
    );
  }
}

String _$startupConfigurationLoaderHash() =>
    r'8ceba9d470cd2b9eb060fb7bc491a09907388870';

/// Selects the app-owned authentication service from the loaded configuration.

@ProviderFor(startupAuthenticationService)
final startupAuthenticationServiceProvider =
    StartupAuthenticationServiceFamily._();

/// Selects the app-owned authentication service from the loaded configuration.

final class StartupAuthenticationServiceProvider
    extends
        $FunctionalProvider<
          AuthenticationService,
          AuthenticationService,
          AuthenticationService
        >
    with $Provider<AuthenticationService> {
  /// Selects the app-owned authentication service from the loaded configuration.
  StartupAuthenticationServiceProvider._({
    required StartupAuthenticationServiceFamily super.from,
    required AppConfig super.argument,
  }) : super(
         retry: null,
         name: r'startupAuthenticationServiceProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$startupAuthenticationServiceHash();

  @override
  String toString() {
    return r'startupAuthenticationServiceProvider'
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
    final argument = this.argument as AppConfig;
    return startupAuthenticationService(ref, argument);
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
    return other is StartupAuthenticationServiceProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$startupAuthenticationServiceHash() =>
    r'0ba293fa6bf2f676c3a96bfda34bcfb51dd80775';

/// Selects the app-owned authentication service from the loaded configuration.

final class StartupAuthenticationServiceFamily extends $Family
    with $FunctionalFamilyOverride<AuthenticationService, AppConfig> {
  StartupAuthenticationServiceFamily._()
    : super(
        retry: null,
        name: r'startupAuthenticationServiceProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Selects the app-owned authentication service from the loaded configuration.

  StartupAuthenticationServiceProvider call(AppConfig configuration) =>
      StartupAuthenticationServiceProvider._(
        argument: configuration,
        from: this,
      );

  @override
  String toString() => r'startupAuthenticationServiceProvider';
}

/// Required native SDK initialization is supplied by bootstrap. Tests can
/// inject deterministic completion and failure behavior.

@ProviderFor(startupRequiredSdkInitializer)
final startupRequiredSdkInitializerProvider =
    StartupRequiredSdkInitializerProvider._();

/// Required native SDK initialization is supplied by bootstrap. Tests can
/// inject deterministic completion and failure behavior.

final class StartupRequiredSdkInitializerProvider
    extends
        $FunctionalProvider<
          StartupRequiredSdkInitializer,
          StartupRequiredSdkInitializer,
          StartupRequiredSdkInitializer
        >
    with $Provider<StartupRequiredSdkInitializer> {
  /// Required native SDK initialization is supplied by bootstrap. Tests can
  /// inject deterministic completion and failure behavior.
  StartupRequiredSdkInitializerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'startupRequiredSdkInitializerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$startupRequiredSdkInitializerHash();

  @$internal
  @override
  $ProviderElement<StartupRequiredSdkInitializer> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  StartupRequiredSdkInitializer create(Ref ref) {
    return startupRequiredSdkInitializer(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StartupRequiredSdkInitializer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StartupRequiredSdkInitializer>(
        value,
      ),
    );
  }
}

String _$startupRequiredSdkInitializerHash() =>
    r'ece1070c1d48f91cbae749f25ea8281fe0fa14be';
