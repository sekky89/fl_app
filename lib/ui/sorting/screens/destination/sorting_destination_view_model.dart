import 'dart:async';

import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/sorting/sorting_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sorting_destination_view_model.freezed.dart';
part 'sorting_destination_view_model.g.dart';

/// Inputs and navigation effects scoped to the sorting destination screen.
/// Immutable scope supplied by the router.
@freezed
abstract class SortingDestinationInput with _$SortingDestinationInput {
  /// Creates the scope for destination selection.
  const factory SortingDestinationInput({required int partnerId, required int candidateId}) = _SortingDestinationInput;
}

/// Destination choices, draft, and effects owned by this screen.
@freezed
abstract class SortingDestinationViewState with _$SortingDestinationViewState {
  /// Creates screen-local input state without copying the flow's business snapshot.
  const factory SortingDestinationViewState({
    NavigationIntent? navigationIntent,
    LogisticsMasters? masters,
    @Default(false) bool busy,
    String? error,
    @Default('') String search,
    int? destinationOfficeId,
    @Default(false) bool containerSorting,
  }) = _SortingDestinationViewState;
  const SortingDestinationViewState._();

  /// Direct delivery destinations available for sorting.
  List<LogisticsMaster> get destinations => masters?.offices ?? const [];
}

/// Owns local screen behavior and delegates business actions to its dedicated flow.
@riverpod
final class SortingDestinationViewModel extends _$SortingDestinationViewModel {
  final _effects = UiEffectIdSequence('sorting-destination');
  int _generation = 0;
  @override
  SortingDestinationViewState build(SortingDestinationInput input) {
    ref.watch(sortingRepositoryProvider);
    ref.onDispose(() {
      _generation++;
    });
    scheduleMicrotask(() {
      if (ref.mounted) unawaited(reload());
    });
    return const SortingDestinationViewState();
  }

  /// Filters only the visible screen list.
  void search(String value) => state = state.copyWith(search: value);

  /// Edits the destination draft before requesting navigation.
  void destination(int? value) => state = state.copyWith(destinationOfficeId: value);

  /// Selects the labeling or container plan before its creation.
  void containerSorting({required bool value}) => state = state.copyWith(containerSorting: value);

  /// Commits this stage and emits navigation only after acceptance.
  Future<void> choose() async {
    if (state.destinationOfficeId == null) return;
    if (state.busy || !state.destinations.any((row) => row.id == state.destinationOfficeId)) return;
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) return;
    final routeId = session.configuration.workflows
        .singleWhere((entry) => entry.workflowId == 'sorting')
        .steps
        .singleWhere((step) => step.stepId == 'work')
        .routeId;
    state = state.copyWith(
      navigationIntent: OpenRouteNavigationIntent(
        id: _effects.next(),
        routeId: routeId,
        queryParameters: [
          RouteParameter(name: 'partnerId', value: '${input.partnerId}'),
          RouteParameter(name: 'candidateId', value: '${input.candidateId}'),
          RouteParameter(name: 'destinationOfficeId', value: '${state.destinationOfficeId}'),
          RouteParameter(name: 'containerSorting', value: '${state.containerSorting}'),
        ],
      ),
    );
  }

  /// Requests a typed back operation executed by the View.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effects.next()));

  /// Retries the current stage's read without creating a new result.
  Future<void> reload() async {
    final generation = ++_generation;
    state = state.copyWith(busy: true, error: null);
    try {
      final masters = await ref.read(sortingRepositoryProvider).masters();
      if (ref.mounted && generation == _generation) state = state.copyWith(masters: masters, busy: false);
    } on LogisticsFailure catch (error) {
      if (ref.mounted && generation == _generation) state = state.copyWith(busy: false, error: error.code);
    } on Object catch (error, stackTrace) {
      if (!ref.mounted || generation != _generation) return;
      ref
          .read(appLoggerProvider)
          .error(
            AppLogEvent.logisticsOperationUnexpected,
            error,
            stackTrace,
            context: AppLogContext(attributes: {'workflow': 'sorting', 'phase': 'load'}),
          );
      state = state.copyWith(busy: false, error: 'unexpected_failure');
    }
  }

  /// Consumes only the effect observed by the navigation executor.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
