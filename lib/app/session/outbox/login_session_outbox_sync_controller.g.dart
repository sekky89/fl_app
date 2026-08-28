// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_session_outbox_sync_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns synchronization for exactly one authenticated login session.

@ProviderFor(LoginSessionOutboxSyncController)
final loginSessionOutboxSyncControllerProvider =
    LoginSessionOutboxSyncControllerFamily._();

/// Owns synchronization for exactly one authenticated login session.
final class LoginSessionOutboxSyncControllerProvider
    extends
        $NotifierProvider<
          LoginSessionOutboxSyncController,
          OutboxSessionSyncState
        > {
  /// Owns synchronization for exactly one authenticated login session.
  LoginSessionOutboxSyncControllerProvider._({
    required LoginSessionOutboxSyncControllerFamily super.from,
    required LoginSessionOutboxSyncId super.argument,
  }) : super(
         retry: null,
         name: r'loginSessionOutboxSyncControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$loginSessionOutboxSyncControllerHash();

  @override
  String toString() {
    return r'loginSessionOutboxSyncControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  LoginSessionOutboxSyncController create() =>
      LoginSessionOutboxSyncController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxSessionSyncState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxSessionSyncState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is LoginSessionOutboxSyncControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$loginSessionOutboxSyncControllerHash() =>
    r'a77cf7107566e4297a18e52314913a3ec8e1cd4f';

/// Owns synchronization for exactly one authenticated login session.

final class LoginSessionOutboxSyncControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          LoginSessionOutboxSyncController,
          OutboxSessionSyncState,
          OutboxSessionSyncState,
          OutboxSessionSyncState,
          LoginSessionOutboxSyncId
        > {
  LoginSessionOutboxSyncControllerFamily._()
    : super(
        retry: null,
        name: r'loginSessionOutboxSyncControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns synchronization for exactly one authenticated login session.

  LoginSessionOutboxSyncControllerProvider call(LoginSessionOutboxSyncId id) =>
      LoginSessionOutboxSyncControllerProvider._(argument: id, from: this);

  @override
  String toString() => r'loginSessionOutboxSyncControllerProvider';
}

/// Owns synchronization for exactly one authenticated login session.

abstract class _$LoginSessionOutboxSyncController
    extends $Notifier<OutboxSessionSyncState> {
  late final _$args = ref.$arg as LoginSessionOutboxSyncId;
  LoginSessionOutboxSyncId get id => _$args;

  OutboxSessionSyncState build(LoginSessionOutboxSyncId id);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<OutboxSessionSyncState, OutboxSessionSyncState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<OutboxSessionSyncState, OutboxSessionSyncState>,
              OutboxSessionSyncState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
