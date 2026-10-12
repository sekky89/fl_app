// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_view_models.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns screen-only filtering and navigation effects, without business state copies.

@ProviderFor(LogisticsHubViewModel)
final logisticsHubViewModelProvider = LogisticsHubViewModelProvider._();

/// Owns screen-only filtering and navigation effects, without business state copies.
final class LogisticsHubViewModelProvider extends $NotifierProvider<LogisticsHubViewModel, LogisticsHubViewState> {
  /// Owns screen-only filtering and navigation effects, without business state copies.
  LogisticsHubViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logisticsHubViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logisticsHubViewModelHash();

  @$internal
  @override
  LogisticsHubViewModel create() => LogisticsHubViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LogisticsHubViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LogisticsHubViewState>(value));
  }
}

String _$logisticsHubViewModelHash() => r'74e996e55cf89377cdba59831256e65dcc3bbbd0';

/// Owns screen-only filtering and navigation effects, without business state copies.

abstract class _$LogisticsHubViewModel extends $Notifier<LogisticsHubViewState> {
  LogisticsHubViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LogisticsHubViewState, LogisticsHubViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LogisticsHubViewState, LogisticsHubViewState>,
              LogisticsHubViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Owns the shipment check confirmation separately from persisted business data.

@ProviderFor(LogisticsWorkViewModel)
final logisticsWorkViewModelProvider = LogisticsWorkViewModelProvider._();

/// Owns the shipment check confirmation separately from persisted business data.
final class LogisticsWorkViewModelProvider extends $NotifierProvider<LogisticsWorkViewModel, LogisticsWorkViewState> {
  /// Owns the shipment check confirmation separately from persisted business data.
  LogisticsWorkViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logisticsWorkViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logisticsWorkViewModelHash();

  @$internal
  @override
  LogisticsWorkViewModel create() => LogisticsWorkViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LogisticsWorkViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LogisticsWorkViewState>(value));
  }
}

String _$logisticsWorkViewModelHash() => r'ff947f84a952e1e70a9d296c1214ad7efa1bab19';

/// Owns the shipment check confirmation separately from persisted business data.

abstract class _$LogisticsWorkViewModel extends $Notifier<LogisticsWorkViewState> {
  LogisticsWorkViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LogisticsWorkViewState, LogisticsWorkViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LogisticsWorkViewState, LogisticsWorkViewState>,
              LogisticsWorkViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
