// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_flow_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BusinessFlowViewModel)
final businessFlowViewModelProvider = BusinessFlowViewModelFamily._();

final class BusinessFlowViewModelProvider
    extends $NotifierProvider<BusinessFlowViewModel, BusinessFlowState> {
  BusinessFlowViewModelProvider._({
    required BusinessFlowViewModelFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'businessFlowViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$businessFlowViewModelHash();

  @override
  String toString() {
    return r'businessFlowViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  BusinessFlowViewModel create() => BusinessFlowViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BusinessFlowState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BusinessFlowState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is BusinessFlowViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$businessFlowViewModelHash() =>
    r'256b3e70bc5490054aff75edba8139047222da67';

final class BusinessFlowViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          BusinessFlowViewModel,
          BusinessFlowState,
          BusinessFlowState,
          BusinessFlowState,
          FlowInstanceId
        > {
  BusinessFlowViewModelFamily._()
    : super(
        retry: null,
        name: r'businessFlowViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BusinessFlowViewModelProvider call(FlowInstanceId flowInstanceId) =>
      BusinessFlowViewModelProvider._(argument: flowInstanceId, from: this);

  @override
  String toString() => r'businessFlowViewModelProvider';
}

abstract class _$BusinessFlowViewModel extends $Notifier<BusinessFlowState> {
  late final _$args = ref.$arg as FlowInstanceId;
  FlowInstanceId get flowInstanceId => _$args;

  BusinessFlowState build(FlowInstanceId flowInstanceId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BusinessFlowState, BusinessFlowState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BusinessFlowState, BusinessFlowState>,
              BusinessFlowState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
