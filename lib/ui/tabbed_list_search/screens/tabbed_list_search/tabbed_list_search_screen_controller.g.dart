// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tabbed_list_search_screen_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns draft and applied filters for the lifetime of the search screen.

@ProviderFor(TabbedListSearchScreenController)
final tabbedListSearchScreenControllerProvider =
    TabbedListSearchScreenControllerProvider._();

/// Owns draft and applied filters for the lifetime of the search screen.
final class TabbedListSearchScreenControllerProvider
    extends
        $NotifierProvider<
          TabbedListSearchScreenController,
          TabbedListSearchScreenState
        > {
  /// Owns draft and applied filters for the lifetime of the search screen.
  TabbedListSearchScreenControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tabbedListSearchScreenControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tabbedListSearchScreenControllerHash();

  @$internal
  @override
  TabbedListSearchScreenController create() =>
      TabbedListSearchScreenController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TabbedListSearchScreenState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TabbedListSearchScreenState>(value),
    );
  }
}

String _$tabbedListSearchScreenControllerHash() =>
    r'2c5d3907f5c6f7a6e0ec2d212a5548c6be879e10';

/// Owns draft and applied filters for the lifetime of the search screen.

abstract class _$TabbedListSearchScreenController
    extends $Notifier<TabbedListSearchScreenState> {
  TabbedListSearchScreenState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<TabbedListSearchScreenState, TabbedListSearchScreenState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                TabbedListSearchScreenState,
                TabbedListSearchScreenState
              >,
              TabbedListSearchScreenState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
