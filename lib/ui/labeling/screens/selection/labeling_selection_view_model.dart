import 'dart:async';

import 'package:fl_app/app/composition/labeling/labeling_providers.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/labeling/labeling_repository.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'labeling_selection_view_model.freezed.dart';
part 'labeling_selection_view_model.g.dart';

/// Typed route inputs distinguish independently owned selection screens.
@freezed
sealed class LabelingSelectionInput with _$LabelingSelectionInput {
  /// Inputs for the partner screen.
  const factory LabelingSelectionInput.partner() = LabelingPartnerInput;

  /// Inputs for the item screen.
  const factory LabelingSelectionInput.item({required int partnerId}) = LabelingItemInput;
}

/// Read snapshot, search draft and effects belonging to one mounted screen.
@freezed
abstract class LabelingSelectionState with _$LabelingSelectionState {
  /// Creates a screen's independent selection state.
  const factory LabelingSelectionState({
    LogisticsMasters? masters,
    @Default([]) List<LogisticsCandidate> candidates,
    @Default('') String search,
    @Default(false) bool busy,
    String? error,
    NavigationIntent? navigationIntent,
  }) = _LabelingSelectionState;
}

/// Uses a Repository Interface without a workflow-wide state owner.
@riverpod
final class LabelingSelectionViewModel extends _$LabelingSelectionViewModel {
  final _effects = UiEffectIdSequence('labeling-selection');
  int _generation = 0;
  LabelingRepository get _repository => ref.read(labelingRepositoryProvider);
  @override
  LabelingSelectionState build(LabelingSelectionInput input) {
    ref.watch(labelingRepositoryProvider);
    ref.onDispose(() {
      _generation++;
    });
    scheduleMicrotask(() {
      if (ref.mounted) unawaited(reload());
    });
    return const LabelingSelectionState();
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
        LabelingPartnerInput() => <LogisticsCandidate>[],
        LabelingItemInput(:final partnerId) => await repository.labelTargets(partnerId),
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
            context: AppLogContext(attributes: {'workflow': 'labeling', 'phase': 'load'}),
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
    final isItem = input is LabelingItemInput;
    if (state.busy ||
        !(isItem ? state.candidates.any((row) => row.id == id) : visibleMasters().any((row) => row.id == id))) {
      return;
    }
    final (stage, parameters) = switch (input) {
      LabelingPartnerInput() => ('item', [RouteParameter(name: 'partnerId', value: '$id')]),
      LabelingItemInput(:final partnerId) => (
        'print',
        [RouteParameter(name: 'partnerId', value: '$partnerId'), RouteParameter(name: 'candidateId', value: '$id')],
      ),
    };
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) return;
    final routeId = session.configuration.workflows
        .singleWhere((entry) => entry.workflowId == 'labeling')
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
