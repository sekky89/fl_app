// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labeling_print_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns screen reads and updates through its Repository Interface.

@ProviderFor(LabelingPrintViewModel)
final labelingPrintViewModelProvider = LabelingPrintViewModelFamily._();

/// Owns screen reads and updates through its Repository Interface.
final class LabelingPrintViewModelProvider extends $NotifierProvider<LabelingPrintViewModel, LabelingPrintViewState> {
  /// Owns screen reads and updates through its Repository Interface.
  LabelingPrintViewModelProvider._({
    required LabelingPrintViewModelFamily super.from,
    required LabelingPrintInput super.argument,
  }) : super(
         retry: null,
         name: r'labelingPrintViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$labelingPrintViewModelHash();

  @override
  String toString() {
    return r'labelingPrintViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  LabelingPrintViewModel create() => LabelingPrintViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LabelingPrintViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LabelingPrintViewState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is LabelingPrintViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$labelingPrintViewModelHash() => r'de7488c58a28b232a001e2c316c1e469b24908a5';

/// Owns screen reads and updates through its Repository Interface.

final class LabelingPrintViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          LabelingPrintViewModel,
          LabelingPrintViewState,
          LabelingPrintViewState,
          LabelingPrintViewState,
          LabelingPrintInput
        > {
  LabelingPrintViewModelFamily._()
    : super(
        retry: null,
        name: r'labelingPrintViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns screen reads and updates through its Repository Interface.

  LabelingPrintViewModelProvider call(LabelingPrintInput input) =>
      LabelingPrintViewModelProvider._(argument: input, from: this);

  @override
  String toString() => r'labelingPrintViewModelProvider';
}

/// Owns screen reads and updates through its Repository Interface.

abstract class _$LabelingPrintViewModel extends $Notifier<LabelingPrintViewState> {
  late final _$args = ref.$arg as LabelingPrintInput;
  LabelingPrintInput get input => _$args;

  LabelingPrintViewState build(LabelingPrintInput input);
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
    return element.handleCreate(ref, () => build(_$args));
  }
}
