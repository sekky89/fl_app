// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outbox_status_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Page-scoped projection of one authenticated user's durable queue.

@ProviderFor(OutboxStatusViewModel)
final outboxStatusViewModelProvider = OutboxStatusViewModelFamily._();

/// Page-scoped projection of one authenticated user's durable queue.
final class OutboxStatusViewModelProvider
    extends $NotifierProvider<OutboxStatusViewModel, OutboxStatusViewState> {
  /// Page-scoped projection of one authenticated user's durable queue.
  OutboxStatusViewModelProvider._({
    required OutboxStatusViewModelFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'outboxStatusViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$outboxStatusViewModelHash();

  @override
  String toString() {
    return r'outboxStatusViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  OutboxStatusViewModel create() => OutboxStatusViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxStatusViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxStatusViewState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is OutboxStatusViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$outboxStatusViewModelHash() =>
    r'f3e685912d3b4bf98bdf51123b6783204467b655';

/// Page-scoped projection of one authenticated user's durable queue.

final class OutboxStatusViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          OutboxStatusViewModel,
          OutboxStatusViewState,
          OutboxStatusViewState,
          OutboxStatusViewState,
          String
        > {
  OutboxStatusViewModelFamily._()
    : super(
        retry: null,
        name: r'outboxStatusViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Page-scoped projection of one authenticated user's durable queue.

  OutboxStatusViewModelProvider call(String userId) =>
      OutboxStatusViewModelProvider._(argument: userId, from: this);

  @override
  String toString() => r'outboxStatusViewModelProvider';
}

/// Page-scoped projection of one authenticated user's durable queue.

abstract class _$OutboxStatusViewModel
    extends $Notifier<OutboxStatusViewState> {
  late final _$args = ref.$arg as String;
  String get userId => _$args;

  OutboxStatusViewState build(String userId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<OutboxStatusViewState, OutboxStatusViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<OutboxStatusViewState, OutboxStatusViewState>,
              OutboxStatusViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
