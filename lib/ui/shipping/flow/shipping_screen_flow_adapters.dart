import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/shipping/flow/contracts/destination_flow_contract.dart';
import 'package:fl_app/ui/shipping/flow/contracts/inspection_flow_contract.dart';
import 'package:fl_app/ui/shipping/flow/contracts/partner_flow_contract.dart';
import 'package:fl_app/ui/shipping/flow/shipping_flow_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shipping_screen_flow_adapters.g.dart';

/// Projects only the partner stage's readable data.
@riverpod
ShippingPartnerData shippingPartnerData(Ref ref) => ref.watch(shippingFlowStoreProvider);

/// Supplies the minimum typed command surface for partner.
@riverpod
ShippingPartnerFlowContract shippingPartnerFlow(Ref ref) => _ShippingPartnerPort(ref);

class _ShippingPartnerPort implements ShippingPartnerFlowContract {
  const _ShippingPartnerPort(this.ref);
  final Ref ref;
  ShippingFlowStore get _flow => ref.read(shippingFlowStoreProvider.notifier);
  @override
  String get nextRouteId => _flow.routeForStage(ShippingStage.destination);
  @override
  Future<bool> reload() => _flow.initialize();
  @override
  Future<bool> choose(int id) => _flow.choosePartner(id);
}

/// Projects only the destination stage's readable data.
@riverpod
ShippingDestinationData shippingDestinationData(Ref ref) => ref.watch(shippingFlowStoreProvider);

/// Supplies the minimum typed command surface for destination.
@riverpod
ShippingDestinationFlowContract shippingDestinationFlow(Ref ref) => _ShippingDestinationPort(ref);

class _ShippingDestinationPort implements ShippingDestinationFlowContract {
  const _ShippingDestinationPort(this.ref);
  final Ref ref;
  ShippingFlowStore get _flow => ref.read(shippingFlowStoreProvider.notifier);
  @override
  String get nextRouteId => _flow.routeForStage(ShippingStage.inspection);
  @override
  Future<bool> reload() => _flow.initialize();
  @override
  Future<bool> choose(int id) => _flow.chooseDestination(id);
}

/// Projects only the inspection stage's readable data.
@riverpod
ShippingInspectionData shippingInspectionData(Ref ref) => ref.watch(shippingFlowStoreProvider);

/// Supplies the minimum typed command surface for inspection.
@riverpod
ShippingInspectionFlowContract shippingInspectionFlow(Ref ref) => _ShippingInspectionPort(ref);

class _ShippingInspectionPort implements ShippingInspectionFlowContract {
  const _ShippingInspectionPort(this.ref);
  final Ref ref;
  ShippingFlowStore get _flow => ref.read(shippingFlowStoreProvider.notifier);
  @override
  Future<bool> reload() => _flow.reloadCandidates();
  @override
  Future<bool> choose(LogisticsCandidate candidate) => _flow.chooseCandidate(candidate);
  @override
  Future<bool> prepare({int? upstreamOrderId}) => _flow.prepare(upstreamOrderId: upstreamOrderId);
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
    int? reservationId,
  }) => _flow.submit(
    quantity: quantity,
    ownerOrgId: ownerOrgId,
    lotId: lotId,
    stockStatusId: stockStatusId,
    sourceLocationId: sourceLocationId,
    reservationId: reservationId,
  );
  @override
  Future<({List<LogisticsStock> stocks, List<LogisticsReservation> reservations})> allocations(int ownerOrgId) =>
      _flow.allocations(ownerOrgId);
}
