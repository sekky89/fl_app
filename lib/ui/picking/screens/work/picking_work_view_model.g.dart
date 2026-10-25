// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'picking_work_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns local screen behavior and delegates business actions to its dedicated flow.

@ProviderFor(PickingWorkViewModel)
final pickingWorkViewModelProvider = PickingWorkViewModelProvider._();

/// Owns local screen behavior and delegates business actions to its dedicated flow.
final class PickingWorkViewModelProvider extends $NotifierProvider<PickingWorkViewModel, PickingWorkViewState> {
  /// Owns local screen behavior and delegates business actions to its dedicated flow.
  PickingWorkViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pickingWorkViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pickingWorkViewModelHash();

  @$internal
  @override
  PickingWorkViewModel create() => PickingWorkViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PickingWorkViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<PickingWorkViewState>(value));
  }
}

String _$pickingWorkViewModelHash() => r'4a75206696ca7347b70058efc318cf4c46576a20';

/// Owns local screen behavior and delegates business actions to its dedicated flow.

abstract class _$PickingWorkViewModel extends $Notifier<PickingWorkViewState> {
  PickingWorkViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PickingWorkViewState, PickingWorkViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PickingWorkViewState, PickingWorkViewState>,
              PickingWorkViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
