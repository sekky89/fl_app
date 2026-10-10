// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'menu_navigation_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns pending navigation effects while the menu screen is mounted.

@ProviderFor(MenuNavigationViewModel)
final menuNavigationViewModelProvider = MenuNavigationViewModelProvider._();

/// Owns pending navigation effects while the menu screen is mounted.
final class MenuNavigationViewModelProvider
    extends $NotifierProvider<MenuNavigationViewModel, NavigationIntent?> {
  /// Owns pending navigation effects while the menu screen is mounted.
  MenuNavigationViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'menuNavigationViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$menuNavigationViewModelHash();

  @$internal
  @override
  MenuNavigationViewModel create() => MenuNavigationViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NavigationIntent? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NavigationIntent?>(value),
    );
  }
}

String _$menuNavigationViewModelHash() =>
    r'8149684e596e1f7b1b774bb537d97e61c69f6d1c';

/// Owns pending navigation effects while the menu screen is mounted.

abstract class _$MenuNavigationViewModel extends $Notifier<NavigationIntent?> {
  NavigationIntent? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NavigationIntent?, NavigationIntent?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NavigationIntent?, NavigationIntent?>,
              NavigationIntent?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
