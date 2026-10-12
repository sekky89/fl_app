// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'imports_flow_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns the imports flow and its retry identities.

@ProviderFor(ImportsFlowStore)
final importsFlowStoreProvider = ImportsFlowStoreProvider._();

/// Owns the imports flow and its retry identities.
final class ImportsFlowStoreProvider
    extends $NotifierProvider<ImportsFlowStore, ImportsFlowState> {
  /// Owns the imports flow and its retry identities.
  ImportsFlowStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'importsFlowStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$importsFlowStoreHash();

  @$internal
  @override
  ImportsFlowStore create() => ImportsFlowStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImportsFlowState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ImportsFlowState>(value),
    );
  }
}

String _$importsFlowStoreHash() => r'eff1659d7a9119ad2a06e090a6b3a5bf21ccbbd2';

/// Owns the imports flow and its retry identities.

abstract class _$ImportsFlowStore extends $Notifier<ImportsFlowState> {
  ImportsFlowState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ImportsFlowState, ImportsFlowState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ImportsFlowState, ImportsFlowState>,
              ImportsFlowState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
