// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labeling_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Composes only the data operations used by the labeling flow.

@ProviderFor(labelingRepository)
final labelingRepositoryProvider = LabelingRepositoryProvider._();

/// Composes only the data operations used by the labeling flow.

final class LabelingRepositoryProvider
    extends
        $FunctionalProvider<
          LabelingRepository,
          LabelingRepository,
          LabelingRepository
        >
    with $Provider<LabelingRepository> {
  /// Composes only the data operations used by the labeling flow.
  LabelingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'labelingRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$labelingRepositoryHash();

  @$internal
  @override
  $ProviderElement<LabelingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LabelingRepository create(Ref ref) {
    return labelingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LabelingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LabelingRepository>(value),
    );
  }
}

String _$labelingRepositoryHash() =>
    r'602f9b7800a823f8bf741216790181e4f3441077';
