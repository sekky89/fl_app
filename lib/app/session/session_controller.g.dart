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

String _$sessionViewHash() => r'5e55bb1c5c4ca855d6ae8cfc9d71d5070865b2bb';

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
    r'00de392179a391175a78b32b20c70ba0baef9987';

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

String _$bootstrapStoreHash() => r'86a70dd32f5dff46abb92649ae502603cc0cdeaf';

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
    extends $AsyncNotifierProvider<LoginSessionStore, LoginSessionState> {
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
}

String _$loginSessionStoreHash() => r'12e30b3c0aaaf345639f121d7533b386eebf467c';

/// Login-session owner of the validated immutable route/menu snapshot.

abstract class _$LoginSessionStore extends $AsyncNotifier<LoginSessionState> {
  FutureOr<LoginSessionState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<LoginSessionState>, LoginSessionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<LoginSessionState>, LoginSessionState>,
              AsyncValue<LoginSessionState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
