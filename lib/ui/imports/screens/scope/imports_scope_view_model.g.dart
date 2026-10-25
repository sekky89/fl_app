// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'imports_scope_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns screen interaction and delegates business actions to its Flow.

@ProviderFor(ImportsScopeViewModel)
final importsScopeViewModelProvider = ImportsScopeViewModelProvider._();

/// Owns screen interaction and delegates business actions to its Flow.
final class ImportsScopeViewModelProvider extends $NotifierProvider<ImportsScopeViewModel, ImportsScopeViewState> {
  /// Owns screen interaction and delegates business actions to its Flow.
  ImportsScopeViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'importsScopeViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$importsScopeViewModelHash();

  @$internal
  @override
  ImportsScopeViewModel create() => ImportsScopeViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImportsScopeViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ImportsScopeViewState>(value));
  }
}

String _$importsScopeViewModelHash() => r'efda838ad9bf2218f76f7b8971c0876ce5fb586b';

/// Owns screen interaction and delegates business actions to its Flow.

abstract class _$ImportsScopeViewModel extends $Notifier<ImportsScopeViewState> {
  ImportsScopeViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ImportsScopeViewState, ImportsScopeViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ImportsScopeViewState, ImportsScopeViewState>,
              ImportsScopeViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
