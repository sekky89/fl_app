// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_flow_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns selections, unsaved input and pending-operation identities for one flow.

@ProviderFor(LogisticsFlowStore)
final logisticsFlowStoreProvider = LogisticsFlowStoreProvider._();

/// Owns selections, unsaved input and pending-operation identities for one flow.
final class LogisticsFlowStoreProvider extends $NotifierProvider<LogisticsFlowStore, LogisticsFlowState> {
  /// Owns selections, unsaved input and pending-operation identities for one flow.
  LogisticsFlowStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logisticsFlowStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logisticsFlowStoreHash();

  @$internal
  @override
  LogisticsFlowStore create() => LogisticsFlowStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LogisticsFlowState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LogisticsFlowState>(value));
  }
}

String _$logisticsFlowStoreHash() => r'5fa417798571c2505d9db90c7831ff8b36f6e3dd';

/// Owns selections, unsaved input and pending-operation identities for one flow.

abstract class _$LogisticsFlowStore extends $Notifier<LogisticsFlowState> {
  LogisticsFlowState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LogisticsFlowState, LogisticsFlowState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LogisticsFlowState, LogisticsFlowState>,
              LogisticsFlowState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
