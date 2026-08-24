// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tabbed_list_search_page_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TabbedListSearchPageController)
final tabbedListSearchPageControllerProvider =
    TabbedListSearchPageControllerProvider._();

final class TabbedListSearchPageControllerProvider
    extends
        $NotifierProvider<
          TabbedListSearchPageController,
          TabbedListSearchPageState
        > {
  TabbedListSearchPageControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tabbedListSearchPageControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tabbedListSearchPageControllerHash();

  @$internal
  @override
  TabbedListSearchPageController create() => TabbedListSearchPageController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TabbedListSearchPageState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TabbedListSearchPageState>(value),
    );
  }
}

String _$tabbedListSearchPageControllerHash() =>
    r'6a1c14f2a71543684c3da97ba185764b718fdffd';

abstract class _$TabbedListSearchPageController
    extends $Notifier<TabbedListSearchPageState> {
  TabbedListSearchPageState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<TabbedListSearchPageState, TabbedListSearchPageState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TabbedListSearchPageState, TabbedListSearchPageState>,
              TabbedListSearchPageState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
