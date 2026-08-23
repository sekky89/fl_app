// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'large_list_lab_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LargeListLabViewModel)
final largeListLabViewModelProvider = LargeListLabViewModelProvider._();

final class LargeListLabViewModelProvider
    extends $NotifierProvider<LargeListLabViewModel, LargeListLabState> {
  LargeListLabViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'largeListLabViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$largeListLabViewModelHash();

  @$internal
  @override
  LargeListLabViewModel create() => LargeListLabViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LargeListLabState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LargeListLabState>(value),
    );
  }
}

String _$largeListLabViewModelHash() =>
    r'b5e22fbb5691062c5f0fe3940b615d1d5ce0b125';

abstract class _$LargeListLabViewModel extends $Notifier<LargeListLabState> {
  LargeListLabState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LargeListLabState, LargeListLabState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LargeListLabState, LargeListLabState>,
              LargeListLabState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
