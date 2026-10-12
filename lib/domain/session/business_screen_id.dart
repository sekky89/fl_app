/// Stable wire IDs in loaded route configuration. Keep these const so fixtures
/// can declare the same contract without constructing runtime route objects.
abstract final class BusinessScreenIds {
  /// Logistics selection and management hub.
  static const logisticsHub = 'logistics_hub';

  /// Logistics execution and shipment check.
  static const logisticsWork = 'logistics_work';
}
