// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outbox_session_sync_view_model.dart';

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

@ProviderFor(OutboxSessionSyncViewModel)
final outboxSessionSyncViewModelProvider = OutboxSessionSyncViewModelFamily._();

/// Owns synchronization for exactly one authenticated login session.
final class OutboxSessionSyncViewModelProvider
    extends
        $NotifierProvider<OutboxSessionSyncViewModel, OutboxSessionSyncState> {
  /// Owns synchronization for exactly one authenticated login session.
  OutboxSessionSyncViewModelProvider._({
    required OutboxSessionSyncViewModelFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'outboxSessionSyncViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$outboxSessionSyncViewModelHash();

  @override
  String toString() {
    return r'outboxSessionSyncViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  OutboxSessionSyncViewModel create() => OutboxSessionSyncViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxSessionSyncState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxSessionSyncState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is OutboxSessionSyncViewModelProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$outboxSessionSyncViewModelHash() =>
    r'cd3e9f048d28350f18abc3a9e1f58daa3152d5d1';

/// Owns synchronization for exactly one authenticated login session.

final class OutboxSessionSyncViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          OutboxSessionSyncViewModel,
          OutboxSessionSyncState,
          OutboxSessionSyncState,
          OutboxSessionSyncState,
          String
        > {
  OutboxSessionSyncViewModelFamily._()
    : super(
        retry: null,
        name: r'outboxSessionSyncViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns synchronization for exactly one authenticated login session.

  OutboxSessionSyncViewModelProvider call(String userId) =>
      OutboxSessionSyncViewModelProvider._(argument: userId, from: this);

  @override
  String toString() => r'outboxSessionSyncViewModelProvider';
}

/// Owns synchronization for exactly one authenticated login session.

abstract class _$OutboxSessionSyncViewModel
    extends $Notifier<OutboxSessionSyncState> {
  late final _$args = ref.$arg as String;
  String get userId => _$args;

  OutboxSessionSyncState build(String userId);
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
