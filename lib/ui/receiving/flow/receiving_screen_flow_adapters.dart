import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/receiving/flow/contracts/item_flow_contract.dart';
import 'package:fl_app/ui/receiving/flow/contracts/partner_flow_contract.dart';
import 'package:fl_app/ui/receiving/flow/contracts/work_flow_contract.dart';
import 'package:fl_app/ui/receiving/flow/receiving_flow_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'receiving_screen_flow_adapters.g.dart';

/// Projects only the partner stage's readable data.
@riverpod
ReceivingPartnerData receivingPartnerData(Ref ref) => ref.watch(receivingFlowStoreProvider);

/// Supplies the minimum typed command surface for partner.
@riverpod
ReceivingPartnerFlowContract receivingPartnerFlow(Ref ref) => _ReceivingPartnerPort(ref);

class _ReceivingPartnerPort implements ReceivingPartnerFlowContract {
  const _ReceivingPartnerPort(this.ref);
  final Ref ref;
  ReceivingFlowStore get _flow => ref.read(receivingFlowStoreProvider.notifier);
  @override
  String get nextRouteId => _flow.routeForStage(ReceivingStage.item);
  @override
  Future<bool> reload() => _flow.initialize();
  @override
  Future<bool> choose(int id) => _flow.choosePartner(id);
}

/// Projects only the item stage's readable data.
@riverpod
ReceivingItemData receivingItemData(Ref ref) => ref.watch(receivingFlowStoreProvider);

/// Supplies the minimum typed command surface for item.
@riverpod
ReceivingItemFlowContract receivingItemFlow(Ref ref) => _ReceivingItemPort(ref);

class _ReceivingItemPort implements ReceivingItemFlowContract {
  const _ReceivingItemPort(this.ref);
  final Ref ref;
  ReceivingFlowStore get _flow => ref.read(receivingFlowStoreProvider.notifier);
  @override
  String get nextRouteId => _flow.routeForStage(ReceivingStage.work);
  @override
  Future<bool> reload() => _flow.reloadCandidates();
  @override
  Future<bool> choose(LogisticsCandidate candidate) => _flow.chooseCandidate(candidate);
}

/// Projects only the work stage's readable data.
@riverpod
ReceivingWorkData receivingWorkData(Ref ref) => ref.watch(receivingFlowStoreProvider);

/// Supplies the minimum typed command surface for work.
@riverpod
ReceivingWorkFlowContract receivingWorkFlow(Ref ref) => _ReceivingWorkPort(ref);

class _ReceivingWorkPort implements ReceivingWorkFlowContract {
  const _ReceivingWorkPort(this.ref);
  final Ref ref;
  ReceivingFlowStore get _flow => ref.read(receivingFlowStoreProvider.notifier);
  @override
  Future<bool> reload() => _flow.refresh();
  @override
  Future<bool> prepare({bool containerSorting = false}) => _flow.prepare(containerSorting: containerSorting);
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
    required int destinationLocationId,
  }) => _flow.submit(
    quantity: quantity,
    ownerOrgId: ownerOrgId,
    lotId: lotId,
    stockStatusId: stockStatusId,
    destinationLocationId: destinationLocationId,
  );
}
