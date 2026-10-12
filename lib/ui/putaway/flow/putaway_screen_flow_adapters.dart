import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/putaway/flow/contracts/item_flow_contract.dart';
import 'package:fl_app/ui/putaway/flow/contracts/location_flow_contract.dart';
import 'package:fl_app/ui/putaway/flow/contracts/work_flow_contract.dart';
import 'package:fl_app/ui/putaway/flow/putaway_flow_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'putaway_screen_flow_adapters.g.dart';

/// Projects only the item stage's readable data.
@riverpod
PutawayItemData putawayItemData(Ref ref) => ref.watch(putawayFlowStoreProvider);

/// Supplies the minimum typed command surface for item.
@riverpod
PutawayItemFlowContract putawayItemFlow(Ref ref) => _PutawayItemPort(ref);

class _PutawayItemPort implements PutawayItemFlowContract {
  const _PutawayItemPort(this.ref);
  final Ref ref;
  PutawayFlowStore get _flow => ref.read(putawayFlowStoreProvider.notifier);
  @override
  String get nextRouteId => _flow.routeForStage(PutawayStage.location);
  @override
  Future<bool> reload() => _flow.reloadCandidates();
  @override
  Future<bool> choose(LogisticsCandidate candidate) => _flow.chooseCandidate(candidate);
}

/// Projects only the location stage's readable data.
@riverpod
PutawayLocationData putawayLocationData(Ref ref) => ref.watch(putawayFlowStoreProvider);

/// Supplies the minimum typed command surface for location.
@riverpod
PutawayLocationFlowContract putawayLocationFlow(Ref ref) => _PutawayLocationPort(ref);

class _PutawayLocationPort implements PutawayLocationFlowContract {
  const _PutawayLocationPort(this.ref);
  final Ref ref;
  PutawayFlowStore get _flow => ref.read(putawayFlowStoreProvider.notifier);
  @override
  String get nextRouteId => _flow.routeForStage(PutawayStage.work);
  @override
  Future<bool> reload() => _flow.initialize();
  @override
  Future<bool> choose(int source, int destination) => _flow.chooseLocations(source, destination);
}

/// Projects only the work stage's readable data.
@riverpod
PutawayWorkData putawayWorkData(Ref ref) => ref.watch(putawayFlowStoreProvider);

/// Supplies the minimum typed command surface for work.
@riverpod
PutawayWorkFlowContract putawayWorkFlow(Ref ref) => _PutawayWorkPort(ref);

class _PutawayWorkPort implements PutawayWorkFlowContract {
  const _PutawayWorkPort(this.ref);
  final Ref ref;
  PutawayFlowStore get _flow => ref.read(putawayFlowStoreProvider.notifier);
  @override
  Future<bool> reload() => _flow.refresh();
  @override
  Future<bool> prepare() => _flow.prepare();
  @override
  Future<bool> refresh() => _flow.refresh();
  @override
  Future<int?> createLot() => _flow.createLot();
  @override
  Future<bool> submit({
    required int quantity,
    required int ownerOrgId,
    required int lotId,
    required int stockStatusId,
  }) => _flow.submit(quantity: quantity, ownerOrgId: ownerOrgId, lotId: lotId, stockStatusId: stockStatusId);
}
