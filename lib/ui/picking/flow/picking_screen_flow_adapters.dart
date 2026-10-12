import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/picking/flow/contracts/item_flow_contract.dart';
import 'package:fl_app/ui/picking/flow/contracts/office_flow_contract.dart';
import 'package:fl_app/ui/picking/flow/contracts/partner_flow_contract.dart';
import 'package:fl_app/ui/picking/flow/contracts/work_flow_contract.dart';
import 'package:fl_app/ui/picking/flow/picking_flow_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'picking_screen_flow_adapters.g.dart';

/// Projects only the partner stage's readable data.
@riverpod
PickingPartnerData pickingPartnerData(Ref ref) => ref.watch(pickingFlowStoreProvider);

/// Supplies the minimum typed command surface for partner.
@riverpod
PickingPartnerFlowContract pickingPartnerFlow(Ref ref) => _PickingPartnerPort(ref);

class _PickingPartnerPort implements PickingPartnerFlowContract {
  const _PickingPartnerPort(this.ref);
  final Ref ref;
  PickingFlowStore get _flow => ref.read(pickingFlowStoreProvider.notifier);
  @override
  String get nextRouteId => _flow.routeForStage(PickingStage.office);
  @override
  Future<bool> reload() => _flow.initialize();
  @override
  Future<bool> choose(int id) => _flow.choosePartner(id);
}

/// Projects only the office stage's readable data.
@riverpod
PickingOfficeData pickingOfficeData(Ref ref) => ref.watch(pickingFlowStoreProvider);

/// Supplies the minimum typed command surface for office.
@riverpod
PickingOfficeFlowContract pickingOfficeFlow(Ref ref) => _PickingOfficePort(ref);

class _PickingOfficePort implements PickingOfficeFlowContract {
  const _PickingOfficePort(this.ref);
  final Ref ref;
  PickingFlowStore get _flow => ref.read(pickingFlowStoreProvider.notifier);
  @override
  String get nextRouteId => _flow.routeForStage(PickingStage.item);
  @override
  Future<bool> reload() => _flow.initialize();
  @override
  Future<bool> choose(int id) => _flow.chooseOffice(id);
}

/// Projects only the item stage's readable data.
@riverpod
PickingItemData pickingItemData(Ref ref) => ref.watch(pickingFlowStoreProvider);

/// Supplies the minimum typed command surface for item.
@riverpod
PickingItemFlowContract pickingItemFlow(Ref ref) => _PickingItemPort(ref);

class _PickingItemPort implements PickingItemFlowContract {
  const _PickingItemPort(this.ref);
  final Ref ref;
  PickingFlowStore get _flow => ref.read(pickingFlowStoreProvider.notifier);
  @override
  String get nextRouteId => _flow.routeForStage(PickingStage.work);
  @override
  Future<bool> reload() => _flow.reloadCandidates();
  @override
  Future<bool> choose(LogisticsCandidate candidate) => _flow.chooseCandidate(candidate);
}

/// Projects only the work stage's readable data.
@riverpod
PickingWorkData pickingWorkData(Ref ref) => ref.watch(pickingFlowStoreProvider);

/// Supplies the minimum typed command surface for work.
@riverpod
PickingWorkFlowContract pickingWorkFlow(Ref ref) => _PickingWorkPort(ref);

class _PickingWorkPort implements PickingWorkFlowContract {
  const _PickingWorkPort(this.ref);
  final Ref ref;
  PickingFlowStore get _flow => ref.read(pickingFlowStoreProvider.notifier);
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
    required int sourceLocationId,
    required int destinationLocationId,
    int? reservationId,
  }) => _flow.submit(
    quantity: quantity,
    ownerOrgId: ownerOrgId,
    lotId: lotId,
    stockStatusId: stockStatusId,
    sourceLocationId: sourceLocationId,
    destinationLocationId: destinationLocationId,
    reservationId: reservationId,
  );
  @override
  Future<({List<LogisticsStock> stocks, List<LogisticsReservation> reservations})> allocations(int ownerOrgId) =>
      _flow.allocations(ownerOrgId);
}
