// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receiving_flow_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns receiving selections and logical mutation identities until flow exit.

@ProviderFor(ReceivingFlowStore)
final receivingFlowStoreProvider = ReceivingFlowStoreProvider._();

/// Owns receiving selections and logical mutation identities until flow exit.
final class ReceivingFlowStoreProvider
    extends $NotifierProvider<ReceivingFlowStore, ReceivingFlowState> {
  /// Owns receiving selections and logical mutation identities until flow exit.
  ReceivingFlowStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receivingFlowStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$receivingFlowStoreHash();

  @$internal
  @override
  ReceivingFlowStore create() => ReceivingFlowStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReceivingFlowState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReceivingFlowState>(value),
    );
  }
}

String _$receivingFlowStoreHash() =>
    r'1dea6fb52832ae968fe8e88986991088aa85fee1';

/// Owns receiving selections and logical mutation identities until flow exit.

abstract class _$ReceivingFlowStore extends $Notifier<ReceivingFlowState> {
  ReceivingFlowState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ReceivingFlowState, ReceivingFlowState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReceivingFlowState, ReceivingFlowState>,
              ReceivingFlowState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
