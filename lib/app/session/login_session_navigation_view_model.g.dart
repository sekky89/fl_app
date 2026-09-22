// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_session_navigation_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LoginSessionNavigationViewModel)
final loginSessionNavigationViewModelProvider =
    LoginSessionNavigationViewModelFamily._();

final class LoginSessionNavigationViewModelProvider
    extends
        $NotifierProvider<LoginSessionNavigationViewModel, NavigationIntent?> {
  LoginSessionNavigationViewModelProvider._({
    required LoginSessionNavigationViewModelFamily super.from,
    required LoginSessionId super.argument,
  }) : super(
         retry: null,
         name: r'loginSessionNavigationViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$loginSessionNavigationViewModelHash();

  @override
  String toString() {
    return r'loginSessionNavigationViewModelProvider'
        ''
        '($argument)';
  }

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

  @override
  bool operator ==(Object other) {
    return other is LoginSessionNavigationViewModelProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$loginSessionNavigationViewModelHash() =>
    r'2b478dfb218372791f5e4ac41a1f4b23fd0b533e';

final class LoginSessionNavigationViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          LoginSessionNavigationViewModel,
          NavigationIntent?,
          NavigationIntent?,
          NavigationIntent?,
          LoginSessionId
        > {
  LoginSessionNavigationViewModelFamily._()
    : super(
        retry: null,
        name: r'loginSessionNavigationViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LoginSessionNavigationViewModelProvider call(LoginSessionId sessionId) =>
      LoginSessionNavigationViewModelProvider._(
        argument: sessionId,
        from: this,
      );

  @override
  String toString() => r'loginSessionNavigationViewModelProvider';
}

abstract class _$LoginSessionNavigationViewModel
    extends $Notifier<NavigationIntent?> {
  late final _$args = ref.$arg as LoginSessionId;
  LoginSessionId get sessionId => _$args;

  NavigationIntent? build(LoginSessionId sessionId);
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
    return element.handleCreate(ref, () => build(_$args));
  }
}
