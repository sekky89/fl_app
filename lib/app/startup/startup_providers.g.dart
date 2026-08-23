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

/// Persistent mobile storage verification is supplied by bootstrap. Web and
/// isolated widget tests intentionally use this no-op implementation.

@ProviderFor(startupOutboxInitializer)
final startupOutboxInitializerProvider = StartupOutboxInitializerProvider._();

/// Persistent mobile storage verification is supplied by bootstrap. Web and
/// isolated widget tests intentionally use this no-op implementation.

final class StartupOutboxInitializerProvider
    extends
        $FunctionalProvider<
          StartupOutboxInitializer,
          StartupOutboxInitializer,
          StartupOutboxInitializer
        >
    with $Provider<StartupOutboxInitializer> {
  /// Persistent mobile storage verification is supplied by bootstrap. Web and
  /// isolated widget tests intentionally use this no-op implementation.
  StartupOutboxInitializerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'startupOutboxInitializerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$startupOutboxInitializerHash();

  @$internal
  @override
  $ProviderElement<StartupOutboxInitializer> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  StartupOutboxInitializer create(Ref ref) {
    return startupOutboxInitializer(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StartupOutboxInitializer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StartupOutboxInitializer>(value),
    );
  }
}

String _$startupOutboxInitializerHash() =>
    r'9f7136516e09f2877017baa9626b1abbfff853a0';

/// Auth0 composition can replace this boundary without changing startup state.

@ProviderFor(startupAuthenticationService)
final startupAuthenticationServiceProvider =
    StartupAuthenticationServiceProvider._();

/// Auth0 composition can replace this boundary without changing startup state.

final class StartupAuthenticationServiceProvider
    extends
        $FunctionalProvider<
          AuthenticationService,
          AuthenticationService,
          AuthenticationService
        >
    with $Provider<AuthenticationService> {
  /// Auth0 composition can replace this boundary without changing startup state.
  StartupAuthenticationServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'startupAuthenticationServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$startupAuthenticationServiceHash();

  @$internal
  @override
  $ProviderElement<AuthenticationService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthenticationService create(Ref ref) {
    return startupAuthenticationService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthenticationService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthenticationService>(value),
    );
  }
}

String _$startupAuthenticationServiceHash() =>
    r'4220febdefd5ae28dc75d784d457085dce10480a';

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
