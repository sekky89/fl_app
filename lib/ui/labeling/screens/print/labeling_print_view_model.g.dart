// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labeling_print_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns local screen behavior and delegates business actions to its dedicated flow.

@ProviderFor(LabelingPrintViewModel)
final labelingPrintViewModelProvider = LabelingPrintViewModelProvider._();

/// Owns local screen behavior and delegates business actions to its dedicated flow.
final class LabelingPrintViewModelProvider extends $NotifierProvider<LabelingPrintViewModel, LabelingPrintViewState> {
  /// Owns local screen behavior and delegates business actions to its dedicated flow.
  LabelingPrintViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'labelingPrintViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$labelingPrintViewModelHash();

  @$internal
  @override
  LabelingPrintViewModel create() => LabelingPrintViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LabelingPrintViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LabelingPrintViewState>(value));
  }
}

String _$labelingPrintViewModelHash() => r'2b6186d11aafbc70c247a076c40f1733b5b94b3c';

/// Owns local screen behavior and delegates business actions to its dedicated flow.

abstract class _$LabelingPrintViewModel extends $Notifier<LabelingPrintViewState> {
  LabelingPrintViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LabelingPrintViewState, LabelingPrintViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LabelingPrintViewState, LabelingPrintViewState>,
              LabelingPrintViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
