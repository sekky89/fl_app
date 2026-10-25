// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'putaway_work_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns local screen behavior and delegates business actions to its dedicated flow.

@ProviderFor(PutawayWorkViewModel)
final putawayWorkViewModelProvider = PutawayWorkViewModelProvider._();

/// Owns local screen behavior and delegates business actions to its dedicated flow.
final class PutawayWorkViewModelProvider extends $NotifierProvider<PutawayWorkViewModel, PutawayWorkViewState> {
  /// Owns local screen behavior and delegates business actions to its dedicated flow.
  PutawayWorkViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'putawayWorkViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$putawayWorkViewModelHash();

  @$internal
  @override
  PutawayWorkViewModel create() => PutawayWorkViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PutawayWorkViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<PutawayWorkViewState>(value));
  }
}

String _$putawayWorkViewModelHash() => r'bf7c3fcf09c66b75332ed2b6963f361619839950';

/// Owns local screen behavior and delegates business actions to its dedicated flow.

abstract class _$PutawayWorkViewModel extends $Notifier<PutawayWorkViewState> {
  PutawayWorkViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PutawayWorkViewState, PutawayWorkViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PutawayWorkViewState, PutawayWorkViewState>,
              PutawayWorkViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
