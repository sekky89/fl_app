// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scan_stale_lab_page_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ScanStaleLabPageController)
final scanStaleLabPageControllerProvider =
    ScanStaleLabPageControllerProvider._();

final class ScanStaleLabPageControllerProvider
    extends
        $NotifierProvider<ScanStaleLabPageController, ScanStaleLabPageState> {
  ScanStaleLabPageControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scanStaleLabPageControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$scanStaleLabPageControllerHash();

  @$internal
  @override
  ScanStaleLabPageController create() => ScanStaleLabPageController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ScanStaleLabPageState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ScanStaleLabPageState>(value),
    );
  }
}

String _$scanStaleLabPageControllerHash() =>
    r'5295656dae06c4168598f04be275b3b9cea85e80';

abstract class _$ScanStaleLabPageController
    extends $Notifier<ScanStaleLabPageState> {
  ScanStaleLabPageState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ScanStaleLabPageState, ScanStaleLabPageState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ScanStaleLabPageState, ScanStaleLabPageState>,
              ScanStaleLabPageState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
