import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/sorting/flow/contracts/destination_flow_contract.dart';
import 'package:fl_app/ui/sorting/flow/contracts/item_flow_contract.dart';
import 'package:fl_app/ui/sorting/flow/contracts/partner_flow_contract.dart';
import 'package:fl_app/ui/sorting/flow/contracts/work_flow_contract.dart';
import 'package:fl_app/ui/sorting/flow/sorting_flow_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sorting_screen_flow_adapters.g.dart';

/// Projects only the partner stage's readable data.
@riverpod
SortingPartnerData sortingPartnerData(Ref ref) => ref.watch(sortingFlowStoreProvider);

/// Supplies the minimum typed command surface for partner.
@riverpod
SortingPartnerFlowContract sortingPartnerFlow(Ref ref) => _SortingPartnerPort(ref);

class _SortingPartnerPort implements SortingPartnerFlowContract {
  const _SortingPartnerPort(this.ref);
  final Ref ref;
  SortingFlowStore get _flow => ref.read(sortingFlowStoreProvider.notifier);
  @override
  String get nextRouteId => _flow.routeForStage(SortingStage.item);
  @override
  Future<bool> reload() => _flow.initialize();
  @override
  Future<bool> choose(int id) => _flow.choosePartner(id);
}

/// Projects only the item stage's readable data.
@riverpod
SortingItemData sortingItemData(Ref ref) => ref.watch(sortingFlowStoreProvider);

/// Supplies the minimum typed command surface for item.
@riverpod
SortingItemFlowContract sortingItemFlow(Ref ref) => _SortingItemPort(ref);

class _SortingItemPort implements SortingItemFlowContract {
  const _SortingItemPort(this.ref);
  final Ref ref;
  SortingFlowStore get _flow => ref.read(sortingFlowStoreProvider.notifier);
  @override
  String get nextRouteId => _flow.routeForStage(SortingStage.destination);
  @override
  Future<bool> reload() => _flow.reloadCandidates();
  @override
  Future<bool> choose(LogisticsCandidate candidate) => _flow.chooseCandidate(candidate);
}

/// Projects only the destination stage's readable data.
@riverpod
SortingDestinationData sortingDestinationData(Ref ref) => ref.watch(sortingFlowStoreProvider);

/// Supplies the minimum typed command surface for destination.
@riverpod
SortingDestinationFlowContract sortingDestinationFlow(Ref ref) => _SortingDestinationPort(ref);

class _SortingDestinationPort implements SortingDestinationFlowContract {
  const _SortingDestinationPort(this.ref);
  final Ref ref;
  SortingFlowStore get _flow => ref.read(sortingFlowStoreProvider.notifier);
  @override
  String get nextRouteId => _flow.routeForStage(SortingStage.work);
  @override
  Future<bool> reload() => _flow.initialize();
  @override
  Future<bool> choose(int id, {required bool containerSorting}) =>
      _flow.chooseDestination(id, containerSorting: containerSorting);
}

/// Projects only the work stage's readable data.
@riverpod
SortingWorkData sortingWorkData(Ref ref) => ref.watch(sortingFlowStoreProvider);

/// Supplies the minimum typed command surface for work.
@riverpod
SortingWorkFlowContract sortingWorkFlow(Ref ref) => _SortingWorkPort(ref);

class _SortingWorkPort implements SortingWorkFlowContract {
  const _SortingWorkPort(this.ref);
  final Ref ref;
  SortingFlowStore get _flow => ref.read(sortingFlowStoreProvider.notifier);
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
    String? containerCode,
  }) => _flow.submit(
    quantity: quantity,
    ownerOrgId: ownerOrgId,
    lotId: lotId,
    stockStatusId: stockStatusId,
    sourceLocationId: sourceLocationId,
    destinationLocationId: destinationLocationId,
    containerCode: containerCode,
  );
}
