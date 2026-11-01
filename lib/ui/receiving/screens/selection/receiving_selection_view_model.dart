import 'dart:async';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/receiving/receiving_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/receiving/receiving_repository.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'receiving_selection_view_model.freezed.dart';
part 'receiving_selection_view_model.g.dart';

/// Typed route inputs distinguish independently owned selection screens.
@freezed
sealed class ReceivingSelectionInput with _$ReceivingSelectionInput {
  /// Inputs for the partner screen.
  const factory ReceivingSelectionInput.partner() = ReceivingPartnerInput;

  /// Inputs for the item screen.
  const factory ReceivingSelectionInput.item({required int partnerId}) = ReceivingItemInput;
}

/// Read snapshot, search draft and effects belonging to one mounted screen.
@freezed
abstract class ReceivingSelectionState with _$ReceivingSelectionState {
  /// Creates a screen's independent selection state.
  const factory ReceivingSelectionState({
    LogisticsMasters? masters,
    @Default([]) List<LogisticsCandidate> candidates,
    @Default('') String search,
    @Default(false) bool busy,
    String? error,
    NavigationIntent? navigationIntent,
  }) = _ReceivingSelectionState;
}

/// Uses a Repository Interface without a workflow-wide state owner.
@riverpod
final class ReceivingSelectionViewModel extends _$ReceivingSelectionViewModel {
  final _effects = UiEffectIdSequence('receiving-selection');
  int _generation = 0;
  ReceivingRepository get _repository => ref.read(receivingRepositoryProvider);
  @override
  ReceivingSelectionState build(ReceivingSelectionInput input) {
    ref.watch(receivingRepositoryProvider);
    ref.onDispose(() {
      _generation++;
    });
    final generation = _generation;
    scheduleMicrotask(() {
      if (ref.mounted && generation == _generation) unawaited(reload());
    });
    return const ReceivingSelectionState();
  }

  /// Reloads only this screen and preserves its search draft.
  Future<void> reload() async {
    final generation = ++_generation;
    state = state.copyWith(busy: true, error: null);
    try {
      final repository = _repository;
      final masters = await repository.masters();
      if (!ref.mounted || generation != _generation) return;
      final candidates = switch (input) {
        ReceivingPartnerInput() => <LogisticsCandidate>[],
        ReceivingItemInput(:final partnerId) => await repository.arrivals(partnerId),
      };
      if (!ref.mounted || generation != _generation) return;
      state = state.copyWith(masters: masters, candidates: candidates, busy: false);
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
            context: AppLogContext(attributes: {'workflow': 'receiving', 'phase': 'read'}),
          );
      state = state.copyWith(busy: false, error: 'unexpected_failure');
    }
  }

  /// Changes screen-owned search text.
  void search(String value) => state = state.copyWith(search: value);

  /// Master rows visible under this screen's input and search.
  List<LogisticsMaster> visibleMasters() {
    return (state.masters?.organizations ?? const <LogisticsMaster>[])
        .where((row) => row.label.toLowerCase().contains(state.search.toLowerCase()))
        .toList(growable: false);
  }

  /// Candidate rows derived without a second mutable list.
  List<LogisticsCandidate> visibleCandidates() => state.candidates
      .where((row) => '${row.itemLabel} ${row.voucherNumber}'.toLowerCase().contains(state.search.toLowerCase()))
      .toList(growable: false);

  /// Emits only scalar selection identities for the next screen.
  void choose(int id) {
    final isItem = input is ReceivingItemInput;
    if (state.busy ||
        !(isItem ? state.candidates.any((row) => row.id == id) : visibleMasters().any((row) => row.id == id))) {
      return;
    }
    final (stage, parameters) = switch (input) {
      ReceivingPartnerInput() => ('item', [RouteParameter(name: 'partnerId', value: '$id')]),
      ReceivingItemInput(:final partnerId) => (
        'work',
        [RouteParameter(name: 'partnerId', value: '$partnerId'), RouteParameter(name: 'candidateId', value: '$id')],
      ),
    };
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) return;
    final routeId = session.configuration.workflows
        .singleWhere((entry) => entry.workflowId == 'receiving')
        .steps
        .singleWhere((step) => step.stepId == stage)
        .routeId;
    state = state.copyWith(
      navigationIntent: OpenRouteNavigationIntent(id: _effects.next(), routeId: routeId, queryParameters: parameters),
    );
  }

  /// Requests ordinary back navigation.
  void back() => state = state.copyWith(navigationIntent: BackNavigationIntent(id: _effects.next()));

  /// Consumes just the observed navigation effect.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
