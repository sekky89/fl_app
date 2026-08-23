// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serial_scan_sample_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(serialReferenceRepository)
final serialReferenceRepositoryProvider = SerialReferenceRepositoryProvider._();

final class SerialReferenceRepositoryProvider
    extends $FunctionalProvider<SerialReferenceRepository, SerialReferenceRepository, SerialReferenceRepository>
    with $Provider<SerialReferenceRepository> {
  SerialReferenceRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serialReferenceRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serialReferenceRepositoryHash();

  @$internal
  @override
  $ProviderElement<SerialReferenceRepository> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  SerialReferenceRepository create(Ref ref) {
    return serialReferenceRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SerialReferenceRepository value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<SerialReferenceRepository>(value));
  }
}

String _$serialReferenceRepositoryHash() => r'a16d1ea84b1c8ff69637301e3c86e119057cf015';

@ProviderFor(loadSerialReferenceSnapshotUseCase)
final loadSerialReferenceSnapshotUseCaseProvider = LoadSerialReferenceSnapshotUseCaseProvider._();

final class LoadSerialReferenceSnapshotUseCaseProvider
    extends
        $FunctionalProvider<
          LoadSerialReferenceSnapshotUseCase,
          LoadSerialReferenceSnapshotUseCase,
          LoadSerialReferenceSnapshotUseCase
        >
    with $Provider<LoadSerialReferenceSnapshotUseCase> {
  LoadSerialReferenceSnapshotUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loadSerialReferenceSnapshotUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loadSerialReferenceSnapshotUseCaseHash();

  @$internal
  @override
  $ProviderElement<LoadSerialReferenceSnapshotUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LoadSerialReferenceSnapshotUseCase create(Ref ref) {
    return loadSerialReferenceSnapshotUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoadSerialReferenceSnapshotUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LoadSerialReferenceSnapshotUseCase>(value),
    );
  }
}

String _$loadSerialReferenceSnapshotUseCaseHash() => r'99dc778e702aef442951db404123ebdc50942a21';
