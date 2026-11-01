// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'imports_upload_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns one upload attempt and its two retry identities, never a history of payloads.

@ProviderFor(ImportsUploadStore)
final importsUploadStoreProvider = ImportsUploadStoreFamily._();

/// Owns one upload attempt and its two retry identities, never a history of payloads.
final class ImportsUploadStoreProvider extends $NotifierProvider<ImportsUploadStore, ImportsUploadState> {
  /// Owns one upload attempt and its two retry identities, never a history of payloads.
  ImportsUploadStoreProvider._({
    required ImportsUploadStoreFamily super.from,
    required (int, int, {int? officeId}) super.argument,
  }) : super(
         retry: null,
         name: r'importsUploadStoreProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$importsUploadStoreHash();

  @override
  String toString() {
    return r'importsUploadStoreProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ImportsUploadStore create() => ImportsUploadStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImportsUploadState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ImportsUploadState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is ImportsUploadStoreProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$importsUploadStoreHash() => r'4103cb8e297f6e1e9ac7a5a026f96e044f6b6b85';

/// Owns one upload attempt and its two retry identities, never a history of payloads.

final class ImportsUploadStoreFamily extends $Family
    with
        $ClassFamilyOverride<
          ImportsUploadStore,
          ImportsUploadState,
          ImportsUploadState,
          ImportsUploadState,
          (int, int, {int? officeId})
        > {
  ImportsUploadStoreFamily._()
    : super(
        retry: null,
        name: r'importsUploadStoreProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns one upload attempt and its two retry identities, never a history of payloads.

  ImportsUploadStoreProvider call(int partnerId, int settingId, {int? officeId}) =>
      ImportsUploadStoreProvider._(argument: (partnerId, settingId, officeId: officeId), from: this);

  @override
  String toString() => r'importsUploadStoreProvider';
}

/// Owns one upload attempt and its two retry identities, never a history of payloads.

abstract class _$ImportsUploadStore extends $Notifier<ImportsUploadState> {
  late final _$args = ref.$arg as (int, int, {int? officeId});
  int get partnerId => _$args.$1;
  int get settingId => _$args.$2;
  int? get officeId => _$args.officeId;

  ImportsUploadState build(int partnerId, int settingId, {int? officeId});
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ImportsUploadState, ImportsUploadState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ImportsUploadState, ImportsUploadState>,
              ImportsUploadState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2, officeId: _$args.officeId));
  }
}

/// Exposes the upload contract while its consuming screen is alive.

@ProviderFor(importsUploadAccess)
final importsUploadAccessProvider = ImportsUploadAccessFamily._();

/// Exposes the upload contract while its consuming screen is alive.

final class ImportsUploadAccessProvider
    extends $FunctionalProvider<ImportsUploadAccess, ImportsUploadAccess, ImportsUploadAccess>
    with $Provider<ImportsUploadAccess> {
  /// Exposes the upload contract while its consuming screen is alive.
  ImportsUploadAccessProvider._({
    required ImportsUploadAccessFamily super.from,
    required (int, int, {int? officeId}) super.argument,
  }) : super(
         retry: null,
         name: r'importsUploadAccessProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$importsUploadAccessHash();

  @override
  String toString() {
    return r'importsUploadAccessProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<ImportsUploadAccess> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  ImportsUploadAccess create(Ref ref) {
    final argument = this.argument as (int, int, {int? officeId});
    return importsUploadAccess(ref, argument.$1, argument.$2, officeId: argument.officeId);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImportsUploadAccess value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ImportsUploadAccess>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is ImportsUploadAccessProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$importsUploadAccessHash() => r'0d92d9cdf15621a9add4c3f288c019528c367a89';

/// Exposes the upload contract while its consuming screen is alive.

final class ImportsUploadAccessFamily extends $Family
    with $FunctionalFamilyOverride<ImportsUploadAccess, (int, int, {int? officeId})> {
  ImportsUploadAccessFamily._()
    : super(
        retry: null,
        name: r'importsUploadAccessProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Exposes the upload contract while its consuming screen is alive.

  ImportsUploadAccessProvider call(int partnerId, int settingId, {int? officeId}) =>
      ImportsUploadAccessProvider._(argument: (partnerId, settingId, officeId: officeId), from: this);

  @override
  String toString() => r'importsUploadAccessProvider';
}
