import 'dart:async';

import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/shipping/shipping_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/shipping/shipping_repository.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shipping_selection_view_model.freezed.dart';
part 'shipping_selection_view_model.g.dart';

/// Typed route inputs distinguish independently owned selection screens.
@freezed
sealed class ShippingSelectionInput with _$ShippingSelectionInput {
  /// Inputs for the partner screen.
  const factory ShippingSelectionInput.partner() = ShippingPartnerInput;

  /// Inputs for the item screen.
  const factory ShippingSelectionInput.destination({required int partnerId}) = ShippingDestinationInput;
}

/// Read snapshot, search draft and effects belonging to one mounted screen.
@freezed
abstract class ShippingSelectionState with _$ShippingSelectionState {
  /// Creates a screen's independent selection state.
  const factory ShippingSelectionState({
    LogisticsMasters? masters,
    @Default([]) List<LogisticsCandidate> candidates,
    @Default('') String search,
    @Default(false) bool busy,
    String? error,
    NavigationIntent? navigationIntent,
  }) = _ShippingSelectionState;
}

/// Uses a Repository Interface without a workflow-wide state owner.
@riverpod
final class ShippingSelectionViewModel extends _$ShippingSelectionViewModel {
  final _effects = UiEffectIdSequence('shipping-selection');
  int _generation = 0;
  ShippingRepository get _repository => ref.read(shippingRepositoryProvider);
  @override
  ShippingSelectionState build(ShippingSelectionInput input) {
    ref.watch(shippingRepositoryProvider);
    ref.onDispose(() {
      _generation++;
    });
    scheduleMicrotask(() {
      if (ref.mounted) unawaited(reload());
    });
    return const ShippingSelectionState();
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
        ShippingPartnerInput() => <LogisticsCandidate>[],
        ShippingDestinationInput() => <LogisticsCandidate>[],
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
            context: AppLogContext(attributes: {'workflow': 'shipping', 'phase': 'load'}),
          );
      state = state.copyWith(busy: false, error: 'unexpected_failure');
    }
  }

  /// Changes screen-owned search text.
  void search(String value) => state = state.copyWith(search: value);

  /// Master rows visible under this screen's input and search.
  List<LogisticsMaster> visibleMasters() {
    final rows = switch (input) {
      ShippingPartnerInput() => state.masters?.organizations ?? const <LogisticsMaster>[],
      ShippingDestinationInput(:final partnerId) =>
        state.masters?.offices.where((row) => row.orgId == partnerId).toList() ?? const <LogisticsMaster>[],
    };
    return rows.where((row) => row.label.toLowerCase().contains(state.search.toLowerCase())).toList(growable: false);
  }

  /// Candidate rows derived without a second mutable list.
  List<LogisticsCandidate> visibleCandidates() => state.candidates
      .where((row) => '${row.itemLabel} ${row.voucherNumber}'.toLowerCase().contains(state.search.toLowerCase()))
      .toList(growable: false);

  /// Emits only scalar selection identities for the next screen.
  void choose(int id) {
    if (state.busy || !visibleMasters().any((row) => row.id == id)) return;
    final (stage, parameters) = switch (input) {
      ShippingPartnerInput() => ('destination', [RouteParameter(name: 'partnerId', value: '$id')]),
      ShippingDestinationInput(:final partnerId) => (
        'inspection',
        [
          RouteParameter(name: 'partnerId', value: '$partnerId'),
          RouteParameter(name: 'destinationOfficeId', value: '$id'),
        ],
      ),
    };
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) return;
    final routeId = session.configuration.workflows
        .singleWhere((entry) => entry.workflowId == 'shipping')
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
