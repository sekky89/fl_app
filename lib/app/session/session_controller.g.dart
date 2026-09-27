// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sessionView)
final sessionViewProvider = SessionViewProvider._();

final class SessionViewProvider
    extends $FunctionalProvider<SessionState, SessionState, SessionState>
    with $Provider<SessionState> {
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

String _$sessionViewHash() => r'5c33e0410788379aeb63cf8805e02c27bbbf9c80';

@ProviderFor(loginSessionConfiguration)
final loginSessionConfigurationProvider = LoginSessionConfigurationFamily._();

final class LoginSessionConfigurationProvider
    extends
        $FunctionalProvider<
          SessionConfiguration,
          SessionConfiguration,
          SessionConfiguration
        >
    with $Provider<SessionConfiguration> {
  LoginSessionConfigurationProvider._({
    required LoginSessionConfigurationFamily super.from,
    required LoginSessionId super.argument,
  }) : super(
         retry: null,
         name: r'loginSessionConfigurationProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$loginSessionConfigurationHash();

  @override
  String toString() {
    return r'loginSessionConfigurationProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<SessionConfiguration> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SessionConfiguration create(Ref ref) {
    final argument = this.argument as LoginSessionId;
    return loginSessionConfiguration(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionConfiguration value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionConfiguration>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is LoginSessionConfigurationProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$loginSessionConfigurationHash() =>
    r'14ad235f0ec63668f9369b52d2f8a5cc6856654a';

final class LoginSessionConfigurationFamily extends $Family
    with $FunctionalFamilyOverride<SessionConfiguration, LoginSessionId> {
  LoginSessionConfigurationFamily._()
    : super(
        retry: null,
        name: r'loginSessionConfigurationProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LoginSessionConfigurationProvider call(LoginSessionId id) =>
      LoginSessionConfigurationProvider._(argument: id, from: this);

  @override
  String toString() => r'loginSessionConfigurationProvider';
}

/// App-lifetime owner of startup, authentication and session identity.

@ProviderFor(BootstrapStore)
final bootstrapStoreProvider = BootstrapStoreProvider._();

/// App-lifetime owner of startup, authentication and session identity.
final class BootstrapStoreProvider
    extends $NotifierProvider<BootstrapStore, BootstrapState> {
  /// App-lifetime owner of startup, authentication and session identity.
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

String _$bootstrapStoreHash() => r'2814bf366868e128f1db0c3791e783853ae5376d';

/// App-lifetime owner of startup, authentication and session identity.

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
final loginSessionStoreProvider = LoginSessionStoreFamily._();

/// Login-session owner of the validated immutable route/menu snapshot.
final class LoginSessionStoreProvider
    extends $NotifierProvider<LoginSessionStore, LoginSessionState> {
  /// Login-session owner of the validated immutable route/menu snapshot.
  LoginSessionStoreProvider._({
    required LoginSessionStoreFamily super.from,
    required LoginSessionId super.argument,
  }) : super(
         retry: null,
         name: r'loginSessionStoreProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$loginSessionStoreHash();

  @override
  String toString() {
    return r'loginSessionStoreProvider'
        ''
        '($argument)';
  }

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

  @override
  bool operator ==(Object other) {
    return other is LoginSessionStoreProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$loginSessionStoreHash() => r'c3fb6758c8fc0aa6c55a415469275974c8c75613';

/// Login-session owner of the validated immutable route/menu snapshot.

final class LoginSessionStoreFamily extends $Family
    with
        $ClassFamilyOverride<
          LoginSessionStore,
          LoginSessionState,
          LoginSessionState,
          LoginSessionState,
          LoginSessionId
        > {
  LoginSessionStoreFamily._()
    : super(
        retry: null,
        name: r'loginSessionStoreProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Login-session owner of the validated immutable route/menu snapshot.

  LoginSessionStoreProvider call(LoginSessionId id) =>
      LoginSessionStoreProvider._(argument: id, from: this);

  @override
  String toString() => r'loginSessionStoreProvider';
}

/// Login-session owner of the validated immutable route/menu snapshot.

abstract class _$LoginSessionStore extends $Notifier<LoginSessionState> {
  late final _$args = ref.$arg as LoginSessionId;
  LoginSessionId get id => _$args;

  LoginSessionState build(LoginSessionId id);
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
    return element.handleCreate(ref, () => build(_$args));
  }
}
