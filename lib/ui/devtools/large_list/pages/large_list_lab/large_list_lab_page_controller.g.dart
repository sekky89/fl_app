// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'large_list_lab_page_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LargeListLabPageController)
final largeListLabPageControllerProvider =
    LargeListLabPageControllerProvider._();

final class LargeListLabPageControllerProvider
    extends
        $NotifierProvider<LargeListLabPageController, LargeListLabPageState> {
  LargeListLabPageControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'largeListLabPageControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$largeListLabPageControllerHash();

  @$internal
  @override
  LargeListLabPageController create() => LargeListLabPageController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LargeListLabPageState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LargeListLabPageState>(value),
    );
  }
}

String _$largeListLabPageControllerHash() =>
    r'84a9822ae56020e7a7a54a4993c5eb17c5dc96a7';

abstract class _$LargeListLabPageController
    extends $Notifier<LargeListLabPageState> {
  LargeListLabPageState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LargeListLabPageState, LargeListLabPageState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LargeListLabPageState, LargeListLabPageState>,
              LargeListLabPageState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
