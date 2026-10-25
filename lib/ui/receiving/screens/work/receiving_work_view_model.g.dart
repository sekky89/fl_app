// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receiving_work_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns local screen behavior and delegates business actions to its dedicated flow.

@ProviderFor(ReceivingWorkViewModel)
final receivingWorkViewModelProvider = ReceivingWorkViewModelProvider._();

/// Owns local screen behavior and delegates business actions to its dedicated flow.
final class ReceivingWorkViewModelProvider extends $NotifierProvider<ReceivingWorkViewModel, ReceivingWorkViewState> {
  /// Owns local screen behavior and delegates business actions to its dedicated flow.
  ReceivingWorkViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receivingWorkViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$receivingWorkViewModelHash();

  @$internal
  @override
  ReceivingWorkViewModel create() => ReceivingWorkViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReceivingWorkViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ReceivingWorkViewState>(value));
  }
}

String _$receivingWorkViewModelHash() => r'08ed07f2c461f3c28babc96f6c98bb0c616b9523';

/// Owns local screen behavior and delegates business actions to its dedicated flow.

abstract class _$ReceivingWorkViewModel extends $Notifier<ReceivingWorkViewState> {
  ReceivingWorkViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ReceivingWorkViewState, ReceivingWorkViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReceivingWorkViewState, ReceivingWorkViewState>,
              ReceivingWorkViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
