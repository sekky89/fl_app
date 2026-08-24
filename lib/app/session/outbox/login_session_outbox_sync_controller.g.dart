// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_session_outbox_sync_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Must be overridden by the application composition root for a logged-in
/// user. It intentionally has no default persistent database binding.

@ProviderFor(outboxSessionSyncService)
final outboxSessionSyncServiceProvider = OutboxSessionSyncServiceFamily._();

/// Must be overridden by the application composition root for a logged-in
/// user. It intentionally has no default persistent database binding.

final class OutboxSessionSyncServiceProvider
    extends
        $FunctionalProvider<
          OutboxSessionSyncService,
          OutboxSessionSyncService,
          OutboxSessionSyncService
        >
    with $Provider<OutboxSessionSyncService> {
  /// Must be overridden by the application composition root for a logged-in
  /// user. It intentionally has no default persistent database binding.
  OutboxSessionSyncServiceProvider._({
    required OutboxSessionSyncServiceFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'outboxSessionSyncServiceProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$outboxSessionSyncServiceHash();

  @override
  String toString() {
    return r'outboxSessionSyncServiceProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<OutboxSessionSyncService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OutboxSessionSyncService create(Ref ref) {
    final argument = this.argument as String;
    return outboxSessionSyncService(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxSessionSyncService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxSessionSyncService>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is OutboxSessionSyncServiceProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$outboxSessionSyncServiceHash() =>
    r'55d152835ecd545b83e18033a65d0c53678eca20';

/// Must be overridden by the application composition root for a logged-in
/// user. It intentionally has no default persistent database binding.

final class OutboxSessionSyncServiceFamily extends $Family
    with $FunctionalFamilyOverride<OutboxSessionSyncService, String> {
  OutboxSessionSyncServiceFamily._()
    : super(
        retry: null,
        name: r'outboxSessionSyncServiceProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Must be overridden by the application composition root for a logged-in
  /// user. It intentionally has no default persistent database binding.

  OutboxSessionSyncServiceProvider call(String userId) =>
      OutboxSessionSyncServiceProvider._(argument: userId, from: this);

  @override
  String toString() => r'outboxSessionSyncServiceProvider';
}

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
    r'1be680af3e65545d8569ac470bd6dc9a0ba8d0de';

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
