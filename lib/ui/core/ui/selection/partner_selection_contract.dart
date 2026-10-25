import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Stable identities that separate screen drafts without encoding business behavior.
enum PartnerScreenKind {
  /// Draft and effects for the receiving selection screen.
  receiving,

  /// Draft and effects for the picking selection screen.
  picking,

  /// Draft and effects for the labeling selection screen.
  labeling,

  /// Draft and effects for the sorting selection screen.
  sorting,

  /// Draft and effects for the shipping selection screen.
  shipping,
}

/// Read-only business snapshot requested by the shared partner screen.
abstract interface class PartnerSelectionData {
  /// Whether the owning flow is performing an operation.
  bool get busy;

  /// Current flow failure, presented by the screen.
  String? get error;

  /// Eligible choices owned by the flow.
  List<LogisticsMaster> get organizations;
}

/// Only the operations required by the shared partner screen.
abstract interface class PartnerSelectionActions {
  /// Commits the selection according to the owning flow's rules.
  Future<bool> choose(int id);

  /// Retries the flow's read operation.
  Future<bool> reload();

  /// Next declared route resolved by the owning flow.
  String get nextRouteId;
}

/// Stateless adaptation for flows whose action and stage names differ.
final class PartnerSelectionCallbacks implements PartnerSelectionActions {
  /// Binds typed actions without exposing a provider or flow to the screen.
  const PartnerSelectionCallbacks({required this.onChoose, required this.onReload, required this.resolveNextRoute});

  /// The flow's selection action.
  final Future<bool> Function(int) onChoose;

  /// The flow's read retry.
  final Future<bool> Function() onReload;

  /// Resolves navigation after an accepted selection.
  final String Function() resolveNextRoute;
  @override
  Future<bool> choose(int id) => onChoose(id);
  @override
  Future<bool> reload() => onReload();
  @override
  String get nextRouteId => resolveNextRoute();
}
