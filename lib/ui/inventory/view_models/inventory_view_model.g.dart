// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Composition must supply the application action used by this ViewModel.

@ProviderFor(submitInventoryUseCase)
final submitInventoryUseCaseProvider = SubmitInventoryUseCaseProvider._();

/// Composition must supply the application action used by this ViewModel.

final class SubmitInventoryUseCaseProvider
    extends
        $FunctionalProvider<
          SubmitInventoryUseCase,
          SubmitInventoryUseCase,
          SubmitInventoryUseCase
        >
    with $Provider<SubmitInventoryUseCase> {
  /// Composition must supply the application action used by this ViewModel.
  SubmitInventoryUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'submitInventoryUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$submitInventoryUseCaseHash();

  @$internal
  @override
  $ProviderElement<SubmitInventoryUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SubmitInventoryUseCase create(Ref ref) {
    return submitInventoryUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SubmitInventoryUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SubmitInventoryUseCase>(value),
    );
  }
}

String _$submitInventoryUseCaseHash() =>
    r'ad93d0b0918d4bfe5855c67579b2dc9300a3e915';

/// Composition must supply the login-session metadata for a submission.

@ProviderFor(inventorySubmissionContext)
final inventorySubmissionContextProvider =
    InventorySubmissionContextProvider._();

/// Composition must supply the login-session metadata for a submission.

final class InventorySubmissionContextProvider
    extends
        $FunctionalProvider<
          InventorySubmissionContext,
          InventorySubmissionContext,
          InventorySubmissionContext
        >
    with $Provider<InventorySubmissionContext> {
  /// Composition must supply the login-session metadata for a submission.
  InventorySubmissionContextProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventorySubmissionContextProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventorySubmissionContextHash();

  @$internal
  @override
  $ProviderElement<InventorySubmissionContext> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventorySubmissionContext create(Ref ref) {
    return inventorySubmissionContext(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventorySubmissionContext value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventorySubmissionContext>(value),
    );
  }
}

String _$inventorySubmissionContextHash() =>
    r'99d0daf5f8c025639fef945c7a29fd2ca760ecf5';

@ProviderFor(inventoryOperationIdFactory)
final inventoryOperationIdFactoryProvider =
    InventoryOperationIdFactoryProvider._();

final class InventoryOperationIdFactoryProvider
    extends
        $FunctionalProvider<
          InventoryOperationIdFactory,
          InventoryOperationIdFactory,
          InventoryOperationIdFactory
        >
    with $Provider<InventoryOperationIdFactory> {
  InventoryOperationIdFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryOperationIdFactoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryOperationIdFactoryHash();

  @$internal
  @override
  $ProviderElement<InventoryOperationIdFactory> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventoryOperationIdFactory create(Ref ref) {
    return inventoryOperationIdFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryOperationIdFactory value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryOperationIdFactory>(value),
    );
  }
}

String _$inventoryOperationIdFactoryHash() =>
    r'bd35b32dc9cbcfa6a19ba39531518fc8ae77fcd3';

@ProviderFor(InventoryViewModel)
final inventoryViewModelProvider = InventoryViewModelFamily._();

final class InventoryViewModelProvider
    extends $NotifierProvider<InventoryViewModel, InventoryState> {
  InventoryViewModelProvider._({
    required InventoryViewModelFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'inventoryViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$inventoryViewModelHash();

  @override
  String toString() {
    return r'inventoryViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  InventoryViewModel create() => InventoryViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is InventoryViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$inventoryViewModelHash() =>
    r'a88b097c74e3a0bf23c87b0f6d6ca32422da658f';

final class InventoryViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          InventoryViewModel,
          InventoryState,
          InventoryState,
          InventoryState,
          FlowInstanceId
        > {
  InventoryViewModelFamily._()
    : super(
        retry: null,
        name: r'inventoryViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  InventoryViewModelProvider call(FlowInstanceId flowId) =>
      InventoryViewModelProvider._(argument: flowId, from: this);

  @override
  String toString() => r'inventoryViewModelProvider';
}

abstract class _$InventoryViewModel extends $Notifier<InventoryState> {
  late final _$args = ref.$arg as FlowInstanceId;
  FlowInstanceId get flowId => _$args;

  InventoryState build(FlowInstanceId flowId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<InventoryState, InventoryState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<InventoryState, InventoryState>,
              InventoryState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
