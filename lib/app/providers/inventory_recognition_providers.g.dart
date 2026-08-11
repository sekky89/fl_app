// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_recognition_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(_fixtureInventoryRecognitionSession)
final _fixtureInventoryRecognitionSessionProvider =
    _FixtureInventoryRecognitionSessionFamily._();

final class _FixtureInventoryRecognitionSessionProvider
    extends
        $FunctionalProvider<
          FixtureImageRecognitionSession,
          FixtureImageRecognitionSession,
          FixtureImageRecognitionSession
        >
    with $Provider<FixtureImageRecognitionSession> {
  _FixtureInventoryRecognitionSessionProvider._({
    required _FixtureInventoryRecognitionSessionFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'_fixtureInventoryRecognitionSessionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() =>
      _$_fixtureInventoryRecognitionSessionHash();

  @override
  String toString() {
    return r'_fixtureInventoryRecognitionSessionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<FixtureImageRecognitionSession> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FixtureImageRecognitionSession create(Ref ref) {
    final argument = this.argument as FlowInstanceId;
    return _fixtureInventoryRecognitionSession(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FixtureImageRecognitionSession value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FixtureImageRecognitionSession>(
        value,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is _FixtureInventoryRecognitionSessionProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$_fixtureInventoryRecognitionSessionHash() =>
    r'366a86730fe62745f32af414b185a3c41d115c15';

final class _FixtureInventoryRecognitionSessionFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FixtureImageRecognitionSession,
          FlowInstanceId
        > {
  _FixtureInventoryRecognitionSessionFamily._()
    : super(
        retry: null,
        name: r'_fixtureInventoryRecognitionSessionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  _FixtureInventoryRecognitionSessionProvider call(
    FlowInstanceId flowInstanceId,
  ) => _FixtureInventoryRecognitionSessionProvider._(
    argument: flowInstanceId,
    from: this,
  );

  @override
  String toString() => r'_fixtureInventoryRecognitionSessionProvider';
}

/// SDK-neutral recognition session selected by the app composition root.

@ProviderFor(inventoryRecognitionSession)
final inventoryRecognitionSessionProvider =
    InventoryRecognitionSessionFamily._();

/// SDK-neutral recognition session selected by the app composition root.

final class InventoryRecognitionSessionProvider
    extends
        $FunctionalProvider<
          ImageRecognitionSession,
          ImageRecognitionSession,
          ImageRecognitionSession
        >
    with $Provider<ImageRecognitionSession> {
  /// SDK-neutral recognition session selected by the app composition root.
  InventoryRecognitionSessionProvider._({
    required InventoryRecognitionSessionFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'inventoryRecognitionSessionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$inventoryRecognitionSessionHash();

  @override
  String toString() {
    return r'inventoryRecognitionSessionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<ImageRecognitionSession> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ImageRecognitionSession create(Ref ref) {
    final argument = this.argument as FlowInstanceId;
    return inventoryRecognitionSession(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImageRecognitionSession value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ImageRecognitionSession>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is InventoryRecognitionSessionProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$inventoryRecognitionSessionHash() =>
    r'7fc79e46214b6dc4e43b9d7dd07dcd2fbb5d2375';

/// SDK-neutral recognition session selected by the app composition root.

final class InventoryRecognitionSessionFamily extends $Family
    with $FunctionalFamilyOverride<ImageRecognitionSession, FlowInstanceId> {
  InventoryRecognitionSessionFamily._()
    : super(
        retry: null,
        name: r'inventoryRecognitionSessionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// SDK-neutral recognition session selected by the app composition root.

  InventoryRecognitionSessionProvider call(FlowInstanceId flowInstanceId) =>
      InventoryRecognitionSessionProvider._(
        argument: flowInstanceId,
        from: this,
      );

  @override
  String toString() => r'inventoryRecognitionSessionProvider';
}

@ProviderFor(inventoryRecognitionAdapter)
final inventoryRecognitionAdapterProvider =
    InventoryRecognitionAdapterFamily._();

final class InventoryRecognitionAdapterProvider
    extends
        $FunctionalProvider<
          InventoryRecognitionAdapter,
          InventoryRecognitionAdapter,
          InventoryRecognitionAdapter
        >
    with $Provider<InventoryRecognitionAdapter> {
  InventoryRecognitionAdapterProvider._({
    required InventoryRecognitionAdapterFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'inventoryRecognitionAdapterProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$inventoryRecognitionAdapterHash();

  @override
  String toString() {
    return r'inventoryRecognitionAdapterProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<InventoryRecognitionAdapter> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventoryRecognitionAdapter create(Ref ref) {
    final argument = this.argument as FlowInstanceId;
    return inventoryRecognitionAdapter(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryRecognitionAdapter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryRecognitionAdapter>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is InventoryRecognitionAdapterProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$inventoryRecognitionAdapterHash() =>
    r'ea827c9bee1d3e0541269d4ab7b5d9aac090a4de';

final class InventoryRecognitionAdapterFamily extends $Family
    with
        $FunctionalFamilyOverride<InventoryRecognitionAdapter, FlowInstanceId> {
  InventoryRecognitionAdapterFamily._()
    : super(
        retry: null,
        name: r'inventoryRecognitionAdapterProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  InventoryRecognitionAdapterProvider call(FlowInstanceId flowInstanceId) =>
      InventoryRecognitionAdapterProvider._(
        argument: flowInstanceId,
        from: this,
      );

  @override
  String toString() => r'inventoryRecognitionAdapterProvider';
}

/// Optional deterministic controls available only for validation fixtures.

@ProviderFor(inventoryRecognitionFixtureControl)
final inventoryRecognitionFixtureControlProvider =
    InventoryRecognitionFixtureControlFamily._();

/// Optional deterministic controls available only for validation fixtures.

final class InventoryRecognitionFixtureControlProvider
    extends
        $FunctionalProvider<
          InventoryRecognitionFixtureControl?,
          InventoryRecognitionFixtureControl?,
          InventoryRecognitionFixtureControl?
        >
    with $Provider<InventoryRecognitionFixtureControl?> {
  /// Optional deterministic controls available only for validation fixtures.
  InventoryRecognitionFixtureControlProvider._({
    required InventoryRecognitionFixtureControlFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'inventoryRecognitionFixtureControlProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() =>
      _$inventoryRecognitionFixtureControlHash();

  @override
  String toString() {
    return r'inventoryRecognitionFixtureControlProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<InventoryRecognitionFixtureControl?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventoryRecognitionFixtureControl? create(Ref ref) {
    final argument = this.argument as FlowInstanceId;
    return inventoryRecognitionFixtureControl(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryRecognitionFixtureControl? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryRecognitionFixtureControl?>(
        value,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is InventoryRecognitionFixtureControlProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$inventoryRecognitionFixtureControlHash() =>
    r'ddb9fc6e951194f3e2ae17989efae44205cae54c';

/// Optional deterministic controls available only for validation fixtures.

final class InventoryRecognitionFixtureControlFamily extends $Family
    with
        $FunctionalFamilyOverride<
          InventoryRecognitionFixtureControl?,
          FlowInstanceId
        > {
  InventoryRecognitionFixtureControlFamily._()
    : super(
        retry: null,
        name: r'inventoryRecognitionFixtureControlProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Optional deterministic controls available only for validation fixtures.

  InventoryRecognitionFixtureControlProvider call(
    FlowInstanceId flowInstanceId,
  ) => InventoryRecognitionFixtureControlProvider._(
    argument: flowInstanceId,
    from: this,
  );

  @override
  String toString() => r'inventoryRecognitionFixtureControlProvider';
}
