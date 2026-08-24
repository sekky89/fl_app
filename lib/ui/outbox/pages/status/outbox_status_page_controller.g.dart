// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outbox_status_page_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Page-scoped projection of one authenticated user's durable queue.

@ProviderFor(OutboxStatusPageController)
final outboxStatusPageControllerProvider = OutboxStatusPageControllerFamily._();

/// Page-scoped projection of one authenticated user's durable queue.
final class OutboxStatusPageControllerProvider
    extends
        $NotifierProvider<OutboxStatusPageController, OutboxStatusPageState> {
  /// Page-scoped projection of one authenticated user's durable queue.
  OutboxStatusPageControllerProvider._({
    required OutboxStatusPageControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'outboxStatusPageControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$outboxStatusPageControllerHash();

  @override
  String toString() {
    return r'outboxStatusPageControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  OutboxStatusPageController create() => OutboxStatusPageController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxStatusPageState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxStatusPageState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is OutboxStatusPageControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$outboxStatusPageControllerHash() =>
    r'69656e9bd358508f19a73b8cf488aaf9a754c4ab';

/// Page-scoped projection of one authenticated user's durable queue.

final class OutboxStatusPageControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          OutboxStatusPageController,
          OutboxStatusPageState,
          OutboxStatusPageState,
          OutboxStatusPageState,
          String
        > {
  OutboxStatusPageControllerFamily._()
    : super(
        retry: null,
        name: r'outboxStatusPageControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Page-scoped projection of one authenticated user's durable queue.

  OutboxStatusPageControllerProvider call(String userId) =>
      OutboxStatusPageControllerProvider._(argument: userId, from: this);

  @override
  String toString() => r'outboxStatusPageControllerProvider';
}

/// Page-scoped projection of one authenticated user's durable queue.

abstract class _$OutboxStatusPageController
    extends $Notifier<OutboxStatusPageState> {
  late final _$args = ref.$arg as String;
  String get userId => _$args;

  OutboxStatusPageState build(String userId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<OutboxStatusPageState, OutboxStatusPageState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<OutboxStatusPageState, OutboxStatusPageState>,
              OutboxStatusPageState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
