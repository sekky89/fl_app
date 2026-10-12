import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/labeling/flow/contracts/item_flow_contract.dart';
import 'package:fl_app/ui/labeling/flow/contracts/partner_flow_contract.dart';
import 'package:fl_app/ui/labeling/flow/contracts/print_flow_contract.dart';
import 'package:fl_app/ui/labeling/flow/labeling_flow_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'labeling_screen_flow_adapters.g.dart';

/// Projects only the partner stage's readable data.
@riverpod
LabelingPartnerData labelingPartnerData(Ref ref) => ref.watch(labelingFlowStoreProvider);

/// Supplies the minimum typed command surface for partner.
@riverpod
LabelingPartnerFlowContract labelingPartnerFlow(Ref ref) => _LabelingPartnerPort(ref);

class _LabelingPartnerPort implements LabelingPartnerFlowContract {
  const _LabelingPartnerPort(this.ref);
  final Ref ref;
  LabelingFlowStore get _flow => ref.read(labelingFlowStoreProvider.notifier);
  @override
  String get nextRouteId => _flow.routeForStage(LabelingStage.item);
  @override
  Future<bool> reload() => _flow.initialize();
  @override
  Future<bool> choose(int id) => _flow.choosePartner(id);
}

/// Projects only the item stage's readable data.
@riverpod
LabelingItemData labelingItemData(Ref ref) => ref.watch(labelingFlowStoreProvider);

/// Supplies the minimum typed command surface for item.
@riverpod
LabelingItemFlowContract labelingItemFlow(Ref ref) => _LabelingItemPort(ref);

class _LabelingItemPort implements LabelingItemFlowContract {
  const _LabelingItemPort(this.ref);
  final Ref ref;
  LabelingFlowStore get _flow => ref.read(labelingFlowStoreProvider.notifier);
  @override
  String get nextRouteId => _flow.routeForStage(LabelingStage.print);
  @override
  Future<bool> reload() => _flow.reloadCandidates();
  @override
  Future<bool> choose(LogisticsCandidate candidate) => _flow.chooseCandidate(candidate);
}

/// Projects only the print stage's readable data.
@riverpod
LabelingPrintData labelingPrintData(Ref ref) => ref.watch(labelingFlowStoreProvider);

/// Supplies the minimum typed command surface for print.
@riverpod
LabelingPrintFlowContract labelingPrintFlow(Ref ref) => _LabelingPrintPort(ref);

class _LabelingPrintPort implements LabelingPrintFlowContract {
  const _LabelingPrintPort(this.ref);
  final Ref ref;
  LabelingFlowStore get _flow => ref.read(labelingFlowStoreProvider.notifier);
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
  @override
  Future<bool> print({required int destinationOfficeId, required int copies}) =>
      _flow.print(destinationOfficeId: destinationOfficeId, copies: copies);
}
