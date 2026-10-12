// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'imports_scope_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Depends exclusively on the scope port.

@ProviderFor(ImportsScopeViewModel)
final importsScopeViewModelProvider = ImportsScopeViewModelProvider._();

/// Depends exclusively on the scope port.
final class ImportsScopeViewModelProvider
    extends $NotifierProvider<ImportsScopeViewModel, ImportsScopeViewState> {
  /// Depends exclusively on the scope port.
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
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ImportsScopeViewState>(value),
    );
  }
}

String _$importsScopeViewModelHash() =>
    r'2e05c9260ccff0b29d45572a7885727ac7006bf0';

/// Depends exclusively on the scope port.

abstract class _$ImportsScopeViewModel
    extends $Notifier<ImportsScopeViewState> {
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
