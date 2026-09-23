// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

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
    r'7bb9e39a2c0dda8cac89f3d862727586bd8bbaef';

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

@ProviderFor(SessionController)
final sessionControllerProvider = SessionControllerProvider._();

final class SessionControllerProvider
    extends $NotifierProvider<SessionController, SessionState> {
  SessionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionControllerHash();

  @$internal
  @override
  SessionController create() => SessionController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionState>(value),
    );
  }
}

String _$sessionControllerHash() => r'3633eb4ab54108e9b45e8c7c3749640e677228c0';

abstract class _$SessionController extends $Notifier<SessionState> {
  SessionState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SessionState, SessionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SessionState, SessionState>,
              SessionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
