// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'imports_upload_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns this screen’s reads, actions and navigation effects.

@ProviderFor(ImportsUploadViewModel)
final importsUploadViewModelProvider = ImportsUploadViewModelFamily._();

/// Owns this screen’s reads, actions and navigation effects.
final class ImportsUploadViewModelProvider extends $NotifierProvider<ImportsUploadViewModel, ImportsUploadViewState> {
  /// Owns this screen’s reads, actions and navigation effects.
  ImportsUploadViewModelProvider._({
    required ImportsUploadViewModelFamily super.from,
    required (int, int, {int? officeId}) super.argument,
  }) : super(
         retry: null,
         name: r'importsUploadViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$importsUploadViewModelHash();

  @override
  String toString() {
    return r'importsUploadViewModelProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ImportsUploadViewModel create() => ImportsUploadViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImportsUploadViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ImportsUploadViewState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is ImportsUploadViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$importsUploadViewModelHash() => r'42b6043ecc813cffffb3092da46c5143b04789ec';

/// Owns this screen’s reads, actions and navigation effects.

final class ImportsUploadViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          ImportsUploadViewModel,
          ImportsUploadViewState,
          ImportsUploadViewState,
          ImportsUploadViewState,
          (int, int, {int? officeId})
        > {
  ImportsUploadViewModelFamily._()
    : super(
        retry: null,
        name: r'importsUploadViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns this screen’s reads, actions and navigation effects.

  ImportsUploadViewModelProvider call(int partnerId, int settingId, {int? officeId}) =>
      ImportsUploadViewModelProvider._(argument: (partnerId, settingId, officeId: officeId), from: this);

  @override
  String toString() => r'importsUploadViewModelProvider';
}

/// Owns this screen’s reads, actions and navigation effects.

abstract class _$ImportsUploadViewModel extends $Notifier<ImportsUploadViewState> {
  late final _$args = ref.$arg as (int, int, {int? officeId});
  int get partnerId => _$args.$1;
  int get settingId => _$args.$2;
  int? get officeId => _$args.officeId;

  ImportsUploadViewState build(int partnerId, int settingId, {int? officeId});
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ImportsUploadViewState, ImportsUploadViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ImportsUploadViewState, ImportsUploadViewState>,
              ImportsUploadViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2, officeId: _$args.officeId));
  }
}
