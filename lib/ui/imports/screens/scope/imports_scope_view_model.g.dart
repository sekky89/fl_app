// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'imports_scope_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns this screen’s reads, actions and navigation effects.

@ProviderFor(ImportsScopeViewModel)
final importsScopeViewModelProvider = ImportsScopeViewModelProvider._();

/// Owns this screen’s reads, actions and navigation effects.
final class ImportsScopeViewModelProvider extends $NotifierProvider<ImportsScopeViewModel, ImportsScopeViewState> {
  /// Owns this screen’s reads, actions and navigation effects.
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

String _$importsScopeViewModelHash() => r'9b9a105a0130628cf245f17cca2e76f31e10caa2';

/// Owns this screen’s reads, actions and navigation effects.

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
