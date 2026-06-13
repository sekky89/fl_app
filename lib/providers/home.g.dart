// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HomeStateModel _$HomeStateModelFromJson(Map<String, dynamic> json) =>
    _HomeStateModel(counter: (json['counter'] as num?)?.toInt() ?? 0);

Map<String, dynamic> _$HomeStateModelToJson(_HomeStateModel instance) =>
    <String, dynamic>{'counter': instance.counter};

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HomeState)
final homeStateProvider = HomeStateProvider._();

final class HomeStateProvider
    extends $NotifierProvider<HomeState, HomeStateModel> {
  HomeStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeStateHash();

  @$internal
  @override
  HomeState create() => HomeState();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HomeStateModel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HomeStateModel>(value),
    );
  }
}

String _$homeStateHash() => r'e9dc6b9981a7f2966dcf7c1eb430e2abd4fed993';

abstract class _$HomeState extends $Notifier<HomeStateModel> {
  HomeStateModel build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<HomeStateModel, HomeStateModel>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<HomeStateModel, HomeStateModel>,
              HomeStateModel,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
