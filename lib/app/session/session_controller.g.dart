// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Combines bootstrap and session state into one read-only routing projection.

@ProviderFor(sessionView)
final sessionViewProvider = SessionViewProvider._();

/// Combines bootstrap and session state into one read-only routing projection.

final class SessionViewProvider
    extends $FunctionalProvider<SessionState, SessionState, SessionState>
    with $Provider<SessionState> {
  /// Combines bootstrap and session state into one read-only routing projection.
  SessionViewProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionViewProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionViewHash();

  @$internal
  @override
  $ProviderElement<SessionState> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SessionState create(Ref ref) {
    return sessionView(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionState>(value),
    );
  }
}

String _$sessionViewHash() => r'c01b6c55935b685d27e7237dd5b8c17b9ac39d11';

/// Captures the active validated snapshot for mounted session consumers.
///
/// Throws [StateError] after the authenticated session has ended.

@ProviderFor(loginSessionConfiguration)
final loginSessionConfigurationProvider = LoginSessionConfigurationProvider._();

/// Captures the active validated snapshot for mounted session consumers.
///
/// Throws [StateError] after the authenticated session has ended.

final class LoginSessionConfigurationProvider
    extends
        $FunctionalProvider<
          SessionConfiguration,
          SessionConfiguration,
          SessionConfiguration
        >
    with $Provider<SessionConfiguration> {
  /// Captures the active validated snapshot for mounted session consumers.
  ///
  /// Throws [StateError] after the authenticated session has ended.
  LoginSessionConfigurationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginSessionConfigurationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginSessionConfigurationHash();

  @$internal
  @override
  $ProviderElement<SessionConfiguration> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SessionConfiguration create(Ref ref) {
    return loginSessionConfiguration(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionConfiguration value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionConfiguration>(value),
    );
  }
}

String _$loginSessionConfigurationHash() =>
    r'9bfd6898cae51a9c22853ade01d65c8f8dffe6f4';

/// App-lifetime owner of startup and authentication.

@ProviderFor(BootstrapStore)
final bootstrapStoreProvider = BootstrapStoreProvider._();

/// App-lifetime owner of startup and authentication.
final class BootstrapStoreProvider
    extends $NotifierProvider<BootstrapStore, BootstrapState> {
  /// App-lifetime owner of startup and authentication.
  BootstrapStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bootstrapStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bootstrapStoreHash();

  @$internal
  @override
  BootstrapStore create() => BootstrapStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BootstrapState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BootstrapState>(value),
    );
  }
}

String _$bootstrapStoreHash() => r'550fad5d5e3857f5c971e3311b83f53b3d2138ee';

/// App-lifetime owner of startup and authentication.

abstract class _$BootstrapStore extends $Notifier<BootstrapState> {
  BootstrapState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BootstrapState, BootstrapState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BootstrapState, BootstrapState>,
              BootstrapState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Login-session owner of the validated immutable route/menu snapshot.

@ProviderFor(LoginSessionStore)
final loginSessionStoreProvider = LoginSessionStoreProvider._();

/// Login-session owner of the validated immutable route/menu snapshot.
final class LoginSessionStoreProvider
    extends $NotifierProvider<LoginSessionStore, LoginSessionState> {
  /// Login-session owner of the validated immutable route/menu snapshot.
  LoginSessionStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginSessionStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginSessionStoreHash();

  @$internal
  @override
  LoginSessionStore create() => LoginSessionStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoginSessionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LoginSessionState>(value),
    );
  }
}

String _$loginSessionStoreHash() => r'693712c890cd25532839323b66af4c51c4703292';

/// Login-session owner of the validated immutable route/menu snapshot.

abstract class _$LoginSessionStore extends $Notifier<LoginSessionState> {
  LoginSessionState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LoginSessionState, LoginSessionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LoginSessionState, LoginSessionState>,
              LoginSessionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
