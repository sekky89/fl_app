enum InventoryDataProfile { small, medium, large }

/// Deterministic update-send behavior selected by the validation lab.
///
/// These application outcomes intentionally avoid transport status codes so
/// the same scenarios can drive fixture and mock-API implementations.
enum SendOutcomeFixture {
  onlineSuccess,
  offline,
  transientFailure,
  pessimisticLockConflict,
  dataConflict,
  serverValidation,
}
