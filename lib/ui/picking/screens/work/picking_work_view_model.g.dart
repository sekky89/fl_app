// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'picking_work_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns this screen's reads, updates, retry identities and immutable draft.

@ProviderFor(PickingWorkViewModel)
final pickingWorkViewModelProvider = PickingWorkViewModelFamily._();

/// Owns this screen's reads, updates, retry identities and immutable draft.
final class PickingWorkViewModelProvider extends $NotifierProvider<PickingWorkViewModel, PickingWorkViewState> {
  /// Owns this screen's reads, updates, retry identities and immutable draft.
  PickingWorkViewModelProvider._({
    required PickingWorkViewModelFamily super.from,
    required PickingWorkInput super.argument,
  }) : super(
         retry: null,
         name: r'pickingWorkViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$pickingWorkViewModelHash();

  @override
  String toString() {
    return r'pickingWorkViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PickingWorkViewModel create() => PickingWorkViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PickingWorkViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<PickingWorkViewState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is PickingWorkViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$pickingWorkViewModelHash() => r'27e952dd1938bf5daddf2938669fc30f93b9b06f';

/// Owns this screen's reads, updates, retry identities and immutable draft.

final class PickingWorkViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          PickingWorkViewModel,
          PickingWorkViewState,
          PickingWorkViewState,
          PickingWorkViewState,
          PickingWorkInput
        > {
  PickingWorkViewModelFamily._()
    : super(
        retry: null,
        name: r'pickingWorkViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns this screen's reads, updates, retry identities and immutable draft.

  PickingWorkViewModelProvider call(PickingWorkInput input) =>
      PickingWorkViewModelProvider._(argument: input, from: this);

  @override
  String toString() => r'pickingWorkViewModelProvider';
}

/// Owns this screen's reads, updates, retry identities and immutable draft.

abstract class _$PickingWorkViewModel extends $Notifier<PickingWorkViewState> {
  late final _$args = ref.$arg as PickingWorkInput;
  PickingWorkInput get input => _$args;

  PickingWorkViewState build(PickingWorkInput input);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PickingWorkViewState, PickingWorkViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PickingWorkViewState, PickingWorkViewState>,
              PickingWorkViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
