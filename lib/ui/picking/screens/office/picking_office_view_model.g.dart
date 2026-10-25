// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'picking_office_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns local screen behavior and delegates business actions to its dedicated flow.

@ProviderFor(PickingOfficeViewModel)
final pickingOfficeViewModelProvider = PickingOfficeViewModelProvider._();

/// Owns local screen behavior and delegates business actions to its dedicated flow.
final class PickingOfficeViewModelProvider extends $NotifierProvider<PickingOfficeViewModel, PickingOfficeViewState> {
  /// Owns local screen behavior and delegates business actions to its dedicated flow.
  PickingOfficeViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pickingOfficeViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pickingOfficeViewModelHash();

  @$internal
  @override
  PickingOfficeViewModel create() => PickingOfficeViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PickingOfficeViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<PickingOfficeViewState>(value));
  }
}

String _$pickingOfficeViewModelHash() => r'76a192528590c2aeee0403265be1c9b14f9dc439';

/// Owns local screen behavior and delegates business actions to its dedicated flow.

abstract class _$PickingOfficeViewModel extends $Notifier<PickingOfficeViewState> {
  PickingOfficeViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PickingOfficeViewState, PickingOfficeViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PickingOfficeViewState, PickingOfficeViewState>,
              PickingOfficeViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
