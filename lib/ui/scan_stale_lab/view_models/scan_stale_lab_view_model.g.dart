// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scan_stale_lab_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ScanStaleLabViewModel)
final scanStaleLabViewModelProvider = ScanStaleLabViewModelProvider._();

final class ScanStaleLabViewModelProvider
    extends $NotifierProvider<ScanStaleLabViewModel, ScanStaleLabState> {
  ScanStaleLabViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scanStaleLabViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$scanStaleLabViewModelHash();

  @$internal
  @override
  ScanStaleLabViewModel create() => ScanStaleLabViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ScanStaleLabState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ScanStaleLabState>(value),
    );
  }
}

String _$scanStaleLabViewModelHash() =>
    r'c0d12cb9e73823d564ed5605dbea9bdbb64c82eb';

abstract class _$ScanStaleLabViewModel extends $Notifier<ScanStaleLabState> {
  ScanStaleLabState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ScanStaleLabState, ScanStaleLabState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ScanStaleLabState, ScanStaleLabState>,
              ScanStaleLabState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
