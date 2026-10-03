// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_session_navigation_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns pending menu navigation effects for one mounted login session.

@ProviderFor(LoginSessionNavigationViewModel)
final loginSessionNavigationViewModelProvider =
    LoginSessionNavigationViewModelProvider._();

/// Owns pending menu navigation effects for one mounted login session.
final class LoginSessionNavigationViewModelProvider
    extends
        $NotifierProvider<LoginSessionNavigationViewModel, NavigationIntent?> {
  /// Owns pending menu navigation effects for one mounted login session.
  LoginSessionNavigationViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginSessionNavigationViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginSessionNavigationViewModelHash();

  @$internal
  @override
  LoginSessionNavigationViewModel create() => LoginSessionNavigationViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NavigationIntent? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NavigationIntent?>(value),
    );
  }
}

String _$loginSessionNavigationViewModelHash() =>
    r'd7200fbe01bca7e73a4a73fbae05ee73c75397cf';

/// Owns pending menu navigation effects for one mounted login session.

abstract class _$LoginSessionNavigationViewModel
    extends $Notifier<NavigationIntent?> {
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
