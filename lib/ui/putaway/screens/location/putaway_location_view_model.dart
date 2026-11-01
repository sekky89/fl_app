import 'dart:async';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/putaway/putaway_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'putaway_location_view_model.freezed.dart';
part 'putaway_location_view_model.g.dart';

/// Immutable selected detail identity supplied by routing.
@freezed
abstract class PutawayLocationInput with _$PutawayLocationInput {
  /// Creates the validated location-screen input.
  const factory PutawayLocationInput({required int candidateId}) = _PutawayLocationInput;
}

/// Choices, draft and effects owned only by the location screen.
@freezed
abstract class PutawayLocationViewState with _$PutawayLocationViewState {
  /// Creates a location selection without shared workflow state.
  const factory PutawayLocationViewState({
    NavigationIntent? navigationIntent,
    @Default([]) List<LogisticsMaster> locations,
    @Default(false) bool busy,
    @Default(false) bool candidateAvailable,
    int? sourceLocationId,
    int? destinationLocationId,
    String? error,
  }) = _PutawayLocationViewState;
}

/// Reads through a Repository Interface and passes only selected identities.
@riverpod
final class PutawayLocationViewModel extends _$PutawayLocationViewModel {
  final _effects = UiEffectIdSequence('putaway-location');
  int _generation = 0;
  @override
  PutawayLocationViewState build(PutawayLocationInput input) {
    ref.watch(putawayRepositoryProvider);
    ref.onDispose(() {
      _generation++;
    });
    final generation = _generation;
    scheduleMicrotask(() {
      if (ref.mounted && generation == _generation) unawaited(reload());
    });
    return const PutawayLocationViewState();
  }

  /// Loads this screen independently and preserves its location draft.
  Future<void> reload() async {
    final generation = ++_generation;
    state = state.copyWith(busy: true, error: null);
    try {
      final repository = ref.read(putawayRepositoryProvider);
      final masters = await repository.masters();
      if (!ref.mounted || generation != _generation) return;
      final candidates = await repository.placements();
      if (!ref.mounted || generation != _generation) return;
      final available = candidates.any((row) => row.id == input.candidateId);
      state = state.copyWith(
        locations: masters.locations,
        candidateAvailable: available,
        busy: false,
        error: available ? null : 'invalid_input',
      );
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
            context: AppLogContext(attributes: {'workflow': 'putaway', 'phase': 'read'}),
          );
      state = state.copyWith(busy: false, error: 'unexpected_failure');
    }
  }

  /// Edits the source location draft.
  void source(int? value) => state = state.copyWith(sourceLocationId: value, error: null);

  /// Edits the destination location draft.
  void destination(int? value) => state = state.copyWith(destinationLocationId: value, error: null);

  /// Validates locations and requests the work screen without creating a plan.
  Future<void> choose() async {
    final source = state.sourceLocationId;
    final destination = state.destinationLocationId;
    if (state.busy ||
        !state.candidateAvailable ||
        source == null ||
        destination == null ||
        source == destination ||
        !state.locations.any((row) => row.id == source) ||
        !state.locations.any((row) => row.id == destination)) {
      state = state.copyWith(error: 'invalid_input');
      return;
    }
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) return;
    final routeId = session.configuration.workflows
        .singleWhere((entry) => entry.workflowId == 'putaway')
        .steps
        .singleWhere((step) => step.stepId == 'work')
        .routeId;
    state = state.copyWith(
      navigationIntent: OpenRouteNavigationIntent(
        id: _effects.next(),
        routeId: routeId,
        queryParameters: [
          RouteParameter(name: 'candidateId', value: '${input.candidateId}'),
          RouteParameter(name: 'sourceLocationId', value: '$source'),
          RouteParameter(name: 'destinationLocationId', value: '$destination'),
        ],
      ),
    );
  }

  /// Requests normal back navigation.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effects.next()));

  /// Consumes just the observed effect.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
