// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_filter_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Keeps an explicitly app-owned filter in memory until the process ends.
///
/// This provider intentionally has no persistence dependency. A new root
/// ProviderScope therefore starts from [AppFilterState]'s defaults.

@ProviderFor(AppFilterViewModel)
final appFilterViewModelProvider = AppFilterViewModelFamily._();

/// Keeps an explicitly app-owned filter in memory until the process ends.
///
/// This provider intentionally has no persistence dependency. A new root
/// ProviderScope therefore starts from [AppFilterState]'s defaults.
final class AppFilterViewModelProvider
    extends $NotifierProvider<AppFilterViewModel, AppFilterState> {
  /// Keeps an explicitly app-owned filter in memory until the process ends.
  ///
  /// This provider intentionally has no persistence dependency. A new root
  /// ProviderScope therefore starts from [AppFilterState]'s defaults.
  AppFilterViewModelProvider._({
    required AppFilterViewModelFamily super.from,
    required AppFilterId super.argument,
  }) : super(
         retry: null,
         name: r'appFilterViewModelProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$appFilterViewModelHash();

  @override
  String toString() {
    return r'appFilterViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AppFilterViewModel create() => AppFilterViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppFilterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppFilterState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is AppFilterViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$appFilterViewModelHash() =>
    r'0c360ec11bd395f86b89b90a4a5b6d923376074f';

/// Keeps an explicitly app-owned filter in memory until the process ends.
///
/// This provider intentionally has no persistence dependency. A new root
/// ProviderScope therefore starts from [AppFilterState]'s defaults.

final class AppFilterViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          AppFilterViewModel,
          AppFilterState,
          AppFilterState,
          AppFilterState,
          AppFilterId
        > {
  AppFilterViewModelFamily._()
    : super(
        retry: null,
        name: r'appFilterViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Keeps an explicitly app-owned filter in memory until the process ends.
  ///
  /// This provider intentionally has no persistence dependency. A new root
  /// ProviderScope therefore starts from [AppFilterState]'s defaults.

  AppFilterViewModelProvider call(AppFilterId filterId) =>
      AppFilterViewModelProvider._(argument: filterId, from: this);

  @override
  String toString() => r'appFilterViewModelProvider';
}

/// Keeps an explicitly app-owned filter in memory until the process ends.
///
/// This provider intentionally has no persistence dependency. A new root
/// ProviderScope therefore starts from [AppFilterState]'s defaults.

abstract class _$AppFilterViewModel extends $Notifier<AppFilterState> {
  late final _$args = ref.$arg as AppFilterId;
  AppFilterId get filterId => _$args;

  AppFilterState build(AppFilterId filterId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AppFilterState, AppFilterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppFilterState, AppFilterState>,
              AppFilterState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
